From: "ivan-m" <ivan-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Black screen with amdgpu
Date: Wed, 16 Jan 2019 12:32:42 +0000
Message-ID: <54050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54050
X-GitHub-Login: ivan-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I last updated my nixos system (new system, Ryzen 2700X, Gigabyte Aurus X470 motherboard, Radeon Vega 64 GPU) in October 2018.  At that point in time booting worked perfectly.

When I now do a `nix-channel --update` and `nixos-rebuild switch` then reboot, after some boot messages I'm left with a black screen with a non-blinking cursor in the top left corner.  Quite often not even SSH will work.

(Rolling back to the channel I had in October and rebuilding fixes it again.  Using the corresponding nixos-unstable kernel version from then works as well.)

I've tried changing kernel version (including what's in nixos-unstable), the solutions in #44813, etc. to no avail.

Full journalctl logs from a failing boot can be found [here](https://gist.github.com/ivan-m/89faa89e2c45219ccc2a7aea6cec52ea).

### Steps to reproduce

Update channels and system.

## Technical details

Working system:

```bash
# nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev
copying path '/nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.14, NixOS, 18.09beta78.6f3bd5db2f4 (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09beta78.6f3bd5db2f4, unstable-19.03pre155751.45a419ab5a2"`
 - channels(ivan): `""`
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

After updating (but not rebooting):

```bash
# nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/4m253khy42mqrv3l3kih6ar75fvi0wl5-bash-interactive-4.4-p23-dev
copying path '/nix/store/4m253khy42mqrv3l3kih6ar75fvi0wl5-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.14, NixOS, 18.09.1922.97e0d53d669 (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1922.97e0d53d669, unstable-19.03pre166308.626233eee6e"`
 - channels(ivan): `""`
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54050
