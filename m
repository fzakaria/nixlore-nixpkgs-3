From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_systemd:_patch_to_make_LXC_work,_see_https://github?= =?utf-8?q?.com/lxc/lxc/issue=E2=80=A6?=
Date: Mon, 26 Mar 2018 12:30:45 +0000
Message-ID: <37862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37862
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

when this patch is not present it is not possible to use LXC on nixos properly with 'user namspace'

see also: https://github.com/lxc/lxc/issues/2226

## note on usability

on nixos we can run a modified version of systemd inside the LXC based container and this patch is only required inside the container. this is pretty cool actually!

**but**, and this is a huge but, it would be helpful to not have to recompile the whole container software stack just because of this small patch not being in systemd in general (on the host and on the guest)

## note on security

> @qknight that pull request in particular changes the behaviour of stuff that systemd does, after fork, but before performing execv of the process in question, for the sub-case when unit has User= Group= specified only. Instead of attempting to use a priviledged KEYCTL_CHOWN operation, privilidges are instead dropped down to User=/Group= specified to create process-session keyring, and then priviledges are elevated back to continue the rest of the process setup code. The session keyring that is setup, is continiously "linked" to the currently forked process, and no communication is performed with the pid1. Overall, there is now less code running with elevated priviledges, and less syscalls used. Overall the security attack surface is now smaller.
>
> I'm about to upload said pull request into ubuntu, and I will be SRUing it. Thus it will be covered by standard Ubuntu & Canonical support and security maintenance offerings.

https://github.com/lxc/lxc/issues/2226#issuecomment-374655548

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37862
base-commit: 37f50c15da53fbb017a1136049bb11dd8280eed6
