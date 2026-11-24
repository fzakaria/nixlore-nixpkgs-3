From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] accountsservice: add support for immutable users + sandboxing
Date: Tue, 24 Nov 2026 16:11:33 +0000
Message-ID: <592634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592634
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124161133.ooX9h_NDHCF-x2y2CEPKPcDRduaGvmvkNLXm1M3tXrk@z>

## Issue

I found a crash in accounts-daemon that only affects NixOS systems with `users.mutableUsers = false`. It is caused by a nixpkgs patch.

### Who is impacted?

NixOS systems with `users.mutableUsers = false` and `services.accounts-daemon.enable = true`. GNOME, COSMIC, Cinnamon, Pantheon and LightDM enable the daemon.

### Reproudction
```accountservice-crash.nix
{
  nixpkgs ? ./.,
}:
let
  pkgs = import nixpkgs { };
in
pkgs.testers.runNixOSTest {
  name = "as-crash";
  nodes.immutable = {
    services.accounts-daemon.enable = true;
    security.polkit.enable = true;
    users.mutableUsers = false;
    users.allowNoPasswordLogin = true;
    users.users.alice = {
      isNormalUser = true;
    };
  };
  testScript = ''
    immutable.start_job("accounts-daemon.service")
    immutable.wait_for_unit("accounts-daemon.service")
    pid = immutable.succeed("systemctl show -p MainPID --value accounts-daemon").strip()
    for method in ["SetRealName s Eve", "SetShell s /bin/sh", "SetPassword ss x y"]:
        print("### alice " + method + ": " + immutable.execute(f"su - alice -c 'busctl call -- org.freedesktop.Accounts /org/freedesktop/Accounts/User1000 org.freedesktop.Accounts.User {method}' 2>&1")[1])
        immutable.sleep(2)
        print("### MainPID " + immutable.execute("systemctl show -p MainPID -p NRestarts -p ActiveState accounts-daemon | tr '\\n' ' '")[1])
    print("### coredumps: " + immutable.execute("coredumpctl list --no-pager 2>&1 | tail -n +2 | wc -l")[1])
    print("### start pid " + pid)
  '';
}
```
```bash
$ nix-build accountsservice-crash.nix --arg nixpkgs 'fetchTarball "https://github.com/NixOS/nixpkgs/archive/9861f4a9fe3d.tar.gz"' --no-out-link
unpacking 'https://github.com/NixOS/nixpkgs/archive/9861f4a9fe3d.tar.gz' into the Git cache...
/nix/store/g59by66pggn0fr816vc53nj8mchsv7az-vm-test-run-as-crash

$ nix log $(nix-instantiate accountsservice-crash.nix --arg nixpkgs 'fetchTarball "https://github.com/NixOS/nixpkgs/archive/9861f4a9fe3d.tar.gz"') | grep -E '^### |segfault'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
immutable # [    8.010518] accounts-daemon[548]: segfault at 5cb3013465f7 ip 00007bcca6b0adcd sp 00007ffeae6496a8 error 4 in libgobject-2.0.so.0.9000.1[41dcd,7bcca6ada000+3a000] likely on CPU 0 (core 0, socket 0)
### alice SetRealName s Eve: Call failed: Modifying users not supported without users.mutableUsers
### MainPID ActiveState=failed MainPID=0 NRestarts=0 
immutable # [   10.214487] accounts-daemon[755]: segfault at 5727d774acce ip 00007a9c49ed4dcd sp 00007ffc9e1149e8 error 4 in libgobject-2.0.so.0.9000.1[41dcd,7a9c49ea4000+3a000] likely on CPU 0 (core 0, socket 0)
### alice SetShell s /bin/sh: Call failed: Modifying users not supported without users.mutableUsers
### MainPID ActiveState=failed MainPID=0 NRestarts=0 
immutable # [   12.396416] accounts-daemon[790]: segfault at 55d8a7d36a7b ip 000074a75a65ddcd sp 00007ffcd36683c8 error 4 in libgobject-2.0.so.0.9000.1[41dcd,74a75a62d000+3a000] likely on CPU 0 (core 0, socket 0)
### alice SetPassword ss x y: Call failed: Modifying users not supported without users.mutableUsers
### MainPID ActiveState=failed MainPID=0 NRestarts=0 
### coredumps: 3
### start pid 548
```
## Commits

- **accountsservice: return TRUE from methods disabled for immutable users**
> The D-Bus method handlers return gboolean, but the guards in Disable-methods-that-change-files-in-etc.patch end with a bare return. GDBus then gets an undefined value after the error reply is sent.
>
> With `users.mutableUsers = false`, a call such as `SetRealName` on one's own account crashes accounts-daemon in `g_object_unref`. GCC 14 reports this as an error, and `-Wno-error=return-mismatch` hid it.
>
> Drop that flag, so the compiler catches this mistake again.

- **accountsservice: drop unneeded GCC 14 workarounds**
> accountsservice 26.27.3 builds with GCC 14 without `-Wno-error=deprecated-declarations` and `-Wno-error=implicit-function-declaration`.

- **accountsservice: reject account type, expiration and auto-login changes when users are immutable**
> SetAccountType runs usermod, SetPasswordExpirationPolicy and SetUserExpirationPolicy run chage, and SetAutomaticLogin writes the display manager config. With `users.mutableUsers = false`, activation overwrites these changes. SetPasswordExpirationPolicy also lets users change the password aging of their own account without admin rights ([accountsservice!190](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/merge_requests/190)).
>
> Return the same NotSupported error as the other disabled methods.

- **nixos/accountsservice: sandbox accounts-daemon when users are immutable**
> The upstream unit gives the daemon write access to `/etc` and the home folders, and every capability, for the shadow tools it runs. With `users.mutableUsers = false`, our patch rejects every method that runs these tools.
>
> Now we remove write access to `/etc` and the home folders, keep only `CAP_SETUID` and `CAP_SETGID` for reading icons as the caller, and add `NoNewPrivileges`, a system call filter and protection for the clock, hostname and kernel logs.
>
> The score in `systemd-analyze security` drops from 5.5 MEDIUM to 1.7 OK. Systems with mutable users are unchanged.

- **nixos/tests/accountsservice: test immutable users**
> Add a node with `users.mutableUsers = false`. Check that users are still listed for the greeter, that they can still set their icon, email and language, that every method that changes users is rejected, that `/etc/passwd`, `/etc/shadow` and `/etc/group` do not change, and that the daemon cannot write to `/etc` or home folders. Check that users can still be created, renamed and deleted on the node with mutable users.

Assisted-By: Claude Code Opus 5.5

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ for n in machine immutable; do U=$(nix-build -A nixosTests.accountsservice.nodes.$n.system.build.toplevel --no-out-link); echo -n "$n: "; systemd-analyze security --offline=true --root=$U $U/etc/systemd/system/accounts-daemon.service | tail -1; done
machine: → Overall exposure level for accounts-daemon.service: 5.5 MEDIUM 😐
immutable: → Overall exposure level for accounts-daemon.service: 1.7 OK 🙂
→ Overall exposure level for accounts-daemon.service: 1.7 OK 🙂
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ $(nix-build -A accountsservice --no-out-link)/libexec/accounts-daemon --version
accounts-daemon 26.27.3
```
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
```bash
$ nix-build -A nixosTests.accountsservice --no-out-link
/nix/store/95h02vhx01l8c2fw4z5vp757dmcq3b95-vm-test-run-accountsservice
```
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592634
base-commit: 23f814119ad78e2259748d44dc985ee0adda6f79
