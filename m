From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME 3 needs boltd for Thunderbolt 3 support
Date: Sun, 17 Feb 2019 11:06:14 +0000
Message-ID: <55938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55938
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As described in [this blog post](https://christian.kellner.me/2017/12/14/introducing-bolt-thunderbolt-3-security-levels-for-gnulinux/), GNOME 3 needs the [bolt daemon](https://gitlab.freedesktop.org/bolt/bolt) to handle authenticating Thunderbolt 3 devices.

This is not yet packaged for NixOS.

I've [attempted to package](https://gist.github.com/callahad/c9808a9bb85d8dcc0338d93eeef0bae0) bolt myself but have thus far been unsuccessful.

### Steps to reproduce

- Start a Gnome 3 session
- Navigate to Settings → Devices → Thunderbolt

__Expected Results:__ A nice GUI as [described here](https://christian.kellner.me/2018/04/23/the-state-of-thunderbolt-3-in-fedora-28/).

__Actual Results:__ An error message:

![screenshot of the error message transcribed below](https://user-images.githubusercontent.com/24193/52911932-4a0d7f00-32a2-11e9-99ae-f9fe9409dc6d.png)

> No Thunderbolt support
>
> Thunderbolt could not be detected.
> Either the system lacks Thunderbolt support, it has been disabled in the BIOS, or is set to an unsupported security level in the BIOS.

(Note: The error message is slightly misleading. Thunderbolt 3 *is* supported and working on my laptop, albeit with authorization disabled, but without `bolt` GNOME doesn't know that.)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.7, NixOS, 19.03pre169108.36f31600749 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre169108.36f31600749"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55938
