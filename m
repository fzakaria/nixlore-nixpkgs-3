From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable hasn't updated for 14 days
Date: Sat, 06 Jun 2015 14:49:58 +0000
Message-ID: <8057.c109592027@nixpkgs.nixlore.dev>
In-Reply-To: <8057@nixpkgs.nixlore.dev>
References: <8057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8057#issuecomment-109592027
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All X11 tests are failing due to `(EE) no screens found`: http://hydra.nixos.org/build/22825473. I think that might be because of https://github.com/NixOS/nixpkgs/commit/0307c27219ba43cc0a78cd370f825deca16eeaa2, as it blacklisted `bochs-drm`: 

```
[tmtynkky@nixvm:~]$ diff -u /nix/store/i10g64jh97izwy51x9clc0dsbklgsnlp-kmod-blacklist-3ubuntu1/modprobe.conf /nix/store/2q84nh0a6nq043rrwly9lvw6xbpcdagj-kmod-blacklist-18-3ubuntu1/modprobe.conf
--- /nix/store/i10g64jh97izwy51x9clc0dsbklgsnlp-kmod-blacklist-3ubuntu1/modprobe.conf   1970-01-01 02:00:01.000000000 +0200
+++ /nix/store/2q84nh0a6nq043rrwly9lvw6xbpcdagj-kmod-blacklist-18-3ubuntu1/modprobe.conf    1970-01-01 02:00:01.000000000 +0200
@@ -35,6 +35,7 @@
 # never load them automatically.
 blacklist aty128fb
 blacklist atyfb
+blacklist bochs-drm
 blacklist radeonfb
 blacklist cirrusfb
 blacklist cyber2000fb
```

... and in the previous working build (http://hydra.nixos.org/build/22779539/log/raw) `bochs-drm` was getting loaded:

```
machine# [   10.307559] [   10.316560] bochs-drm 0000:00:02.0: fb0: bochsdrmfb frame buffer device
machine# [   10.318086] bochs-drm 0000:00:02.0: registered panic notifier
machine# systemd[1]: Starting System Initialization.
machine# [   10.338183] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0
```
