From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Demo, RFC] Gentoo-like use-flags
Date: Thu, 21 Feb 2019 08:26:11 +0000
Message-ID: <56110.c465906622@nixpkgs.nixlore.dev>
In-Reply-To: <56110@nixpkgs.nixlore.dev>
References: <56110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56110#issuecomment-465906622
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij I think Hydra relationship is the most interesting question here. Because without Hydra, such useflags can be created with help of another method: https://github.com/NixOS/nixpkgs/pull/44196

With that PR applied I can define an overlay `use.nix`:
```
self: super: let

  inherit (super) lib;

  useDefinitions = {
    pulseAudio = value: if value then {} else {
      pulseaudio = null;
      libpulseaudio = null;
      pulseSupport = false;
      pulseaudioFull = null;
      pulseaudioSupport = false;
      libpulseaudio-vanilla = null;
    };
  };

  # actually, nixpkgs.config.use, but not sure how to get it correctly in overlay
  useFlags = {
    pulseAudio = false;
  };

  packages = let
    setOfUseSets = lib.mapAttrs (n: v: useDefinitions.${n} v) useFlags;
    useSet = lib.foldl' (acc: x: acc // x) {} (builtins.attrValues setOfUseSets);
  in lib.mapAttrs (n: v:
        if builtins.isAttrs v
            then v.overrideWithScope or (x: v) useSet
            else v
    ) super;

in packages
```

I still need a small patch in `nixpkgs` to make mpv example work:
```
diff --git a/pkgs/development/libraries/ffmpeg/4.nix b/pkgs/development/libraries/ffmpeg/4.nix
index 9821357de3b..03481cafb11 100644
--- a/pkgs/development/libraries/ffmpeg/4.nix
+++ b/pkgs/development/libraries/ffmpeg/4.nix
@@ -1,6 +1,7 @@
 { stdenv, callPackage, fetchpatch
 # Darwin frameworks
 , Cocoa, CoreMedia
+, libpulseaudio
 , ...
 }@args:
```

And, finally a demo:
```
$ NIX_PATH=nixpkgs=$PWD nix-instantiate -A mpv
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/xsly175q6rg9my9s5rj1zi3gdywjshs2-mpv-0.29.1.drv

$ nix-store -qR /nix/store/xsly175q6rg9my9s5rj1zi3gdywjshs2-mpv-0.29.1.drv | grep pulse

$
```
