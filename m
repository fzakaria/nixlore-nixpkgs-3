From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] runInLinuxVM: Ensure tools requiring /etc/passwd work
Date: Thu, 20 Feb 2020 23:28:43 +0000
Message-ID: <80680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80680
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes, but is not limited to:

 * whoami
 * nix >= 2.3.1

See

 * https://github.com/NixOS/nixpkgs/issues/71157
 * https://github.com/NixOS/nixops/issues/1216
 * https://github.com/nix-community/nixops-libvirtd/issues/5

###### Motivation for this change

Fix a *system* regression in 19.09, where nixops will not work using libvirtd, as pointed out personally to me by @JoeDupuis.

This fix, though, is a much broader fix, and could fix any tool that tries to identify the user in this step.

###### Things done

Tested using this:
```nix
let
  pkgs = import <nixpkgs> {};
  script = name: cmd: pkgs.runCommand "runInLinuxVM--lack-of-user--${name}" {
    buildInputs = with pkgs; [
      utillinux
      shadow
    ];
  } ''
    (PS4=" $ "; set -x
      ${cmd}
    )
  '';
  test = name: cmd: pkgs.vmTools.runInLinuxVM (script name cmd);
in
  [
    (test "id" "id | grep root")
    (test "whoami" "whoami")
    # https://github.com/NixOS/nixpkgs/issues/71157
    (test "nix" "${pkgs.nix.out}/bin/nix-store --version")
  ]
```
You can verify that without this fix, both on unstable, and 19.09 this fails in three different, but coherent ways. With this fix applied, it works.

This should be backported to 19.09, in my opinion, as this is a system breakage from a minor bump from nix in the nixops ecosystem.

This **has** to be backported to 20.03 if accepted in master.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80680
base-commit: d1c61f80d846b38f585fa4ace4337c68144245bb
