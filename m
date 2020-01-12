From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnunet: doesn't work without sudo
Date: Sun, 12 Jan 2020 18:48:00 +0000
Message-ID: <77573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77573
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
GNUnet tools do not work unless they are run as root with `sudo`.
Trying to use them gives this error
```
Jan 12 19:37:13-269990 util-disk-25638 ERROR `mkdir' failed on file `/build/gnunet-m-runtime' at disk.c:660 with error: Permission denied
Jan 12 19:37:13-270116 arm-25638 ERROR `mkdir' failed on file `/build/gnunet-m-runtime//gnunet-service-arm.sock' at service.c:1140 with error: Permission denied
Jan 12 19:37:13-270242 util-service-25638 ERROR `bind' failed at service.c:1405 with error: No such file or directory
Jan 12 19:37:13-270288 arm-25638 ERROR `bind' failed at service.c:1558 with error: Success
Jan 12 19:37:13-270368 arm-25638 ERROR Could not bind to any of the ports I was supposed to, refusing to run!
```
**To Reproduce**
(Try something from https://gnunet.org/en/use.html)
Steps to reproduce the behavior:
1. Run `gnunet-arm -s `
2. Run `gnunet-core`
3. Read the log: `cat ~/.cache/gnunet/gnunet*.log`

**Expected behavior**
GNUnet should work without root. `gnunet-core` should show the peers that you're connected to.

**Additional context**
It works fine on Arch Linux and Guix.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.93, NixOS, 19.09.1840.f7d050ed4e3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1840.f7d050ed4e3"`
 - channels(m): `"home-manager-19.09, unstable-20.03pre206786.62ef779f2a5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77573
