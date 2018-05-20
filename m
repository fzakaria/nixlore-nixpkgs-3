From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcsx2: GS plugin failed to open
Date: Sun, 20 May 2018 20:24:51 +0000
Message-ID: <40834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40834
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
pcsx2 does not boot images, because it fails with the error "GS plugin failed to open. Your computer may have insufficient resources or incompatible hardware/drivers."
Tried with both release-18.03 and master.
Also it logs errors, when started:
![image](https://user-images.githubusercontent.com/31535155/40283313-6fef2720-5c7c-11e8-83e6-0b74b97abe5f.png)

I made a screenshot because my Plasma regularly crashed when clicking anything in the log window. Had to reboot the system after, regular methods to restart Plasma didn't work.

My console output when starting PCSX2 looks as follows:
<pre>/nix/store/bqjqqq2fibhvfbz3gv3i6wbw0f9cv81d-bash-4.4-p19/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
Interface is initializing.  Entering Pcsx2App::OnInit!
Applying operating system default language...
SetLanguage: 'English (U.S.)' [en_US] is not supported by the operating system
Command line parsing...
Command line parsed!
</pre>

@hrdinka

### Steps to reproduce
Boot any image with PCSX2

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.41, NixOS, 18.03.132405.ee80654b526 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132405.ee80654b526, nixos-unstable-18.09pre137305.d91caac6c3e, old-17.09"`
 - channels(val): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40834
