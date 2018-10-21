From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia 390: primusrun broken on 18.09 stable X BadMatch X_GLXSwapBuffers
Date: Sun, 21 Oct 2018 20:23:41 +0000
Message-ID: <48795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48795
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With an older version of primus, I am able to succesfully run applications.
Upgrading to master, or to 18.09 breaks.

The only difference between working and non-working primusrun is the nvidia-x11 path. Working has /nix/store/xbc1m27m16gbbcr9ha4b86iasvg1r73s-nvidia-x11-390.77/lib for me, and non-working has /nix/store/m0idarck89062k2hywdx5fi8ppz4xhil-nvidia-x11-390.87/lib though I'm not sure if that's 32-bit or 64-bit (both versions are different).

The paths for both the primus libs are identical.

$ primusrun glxgears
X Error of failed request:  BadMatch (invalid parameter attributes)
  Major opcode of failed request:  155 (GLX)
  Minor opcode of failed request:  11 (X_GLXSwapBuffers)
  Serial number of failed request:  37
  Current serial number in output stream:  38
primus: warning: dropping a frame to avoid deadlock
primus: warning: timeout waiting for display worker
terminate called without an active exception
[1]    13958 abort      primusrun glxgears

I'm able to find similar issues 

### Steps to reproduce

Set up bumblebeed as normal with nvidia. I have

hardware.bumblebee = {
      enable = true;
      driver = "nvidia";
};

Run:
nix run -f channel:nixos-18.09 glxinfo primus -c primusrun glxgears

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.776.6a3f5bcb061 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.932.09195057114"`
 - channels(jason): `"bleeding-edge, lutris.tar.gz, temp-pijul-0.10, unstable-19.03pre155751.45a419ab5a2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

filename:       /run/current-system/kernel-modules/lib/modules/4.14.74/misc/nvidia.ko
alias:          char-major-195-*
version:        390.87

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48795
