From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Demo, RFC] Gentoo-like use-flags
Date: Thu, 21 Feb 2019 14:41:27 +0000
Message-ID: <56110.c466024268@nixpkgs.nixlore.dev>
In-Reply-To: <56110@nixpkgs.nixlore.dev>
References: <56110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56110#issuecomment-466024268
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

offtopic>

> I wonder if there is any restructuring of Nixpkgs that could reduce the amount of pitfalls around overlays; waiting for Nix3 and full language support for extensible attribute sets doesn't sound like an attractive short-term plan…

One of the ways is described in https://github.com/NixOS/nixpkgs/pull/54266#issuecomment-457849380 - add a "guidance" function to each overlay, including all-packages, so it defines (guides) how various overlay components compose. It could be used here as well - override only leaves, recurse into sets. 
/offtopic>

@oxij btw, https://github.com/NixOS/nixpkgs/pull/39580 is nice! Why didn't you want to continue in that way? I've tried it, it still had to have a fix, but small one:
```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 997fbd7ed73..a2bf393c59e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18403,9 +18403,8 @@ in
   mpv = callPackage ../applications/video/mpv rec {
     inherit lua;
     waylandSupport     = stdenv.isLinux;
     alsaSupport        = !stdenv.isDarwin;
-    pulseSupport       = !stdenv.isDarwin;
     rubberbandSupport  = !stdenv.isDarwin;
     dvdreadSupport     = !stdenv.isDarwin;
     dvdnavSupport      = !stdenv.isDarwin;
     drmSupport         = !stdenv.isDarwin;
```
