From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv is not compiled with vaapi support
Date: Fri, 23 Jun 2017 12:41:30 +0000
Message-ID: <26786.c310655212@nixpkgs.nixlore.dev>
In-Reply-To: <26786@nixpkgs.nixlore.dev>
References: <26786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26786#issuecomment-310655212
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this took me a while to figure. It is compiled with vaapi ([source](https://github.com/NixOS/nixpkgs/blob/c49a454210b92f45915d591cce88bd4b12eeb5b3/pkgs/applications/video/mpv/default.nix#L33)) but the vaapiSupport option (along with bs2bSupport, youtubeSupport, cacaSupport) is overridden in all-packages.nix where the package is called. @AndersonTorres added this and i'm not sure what's the motivation.

Removing the default arguments seems to fix this issue:
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cbe2a9bfc5..9ec529d41a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15030,11 +15030,6 @@ with pkgs;
   mpv = callPackage ../applications/video/mpv rec {
     lua = lua5_1;
     lua5_sockets = lua5_1_sockets;
-    youtube-dl = pythonPackages.youtube-dl;
-    bs2bSupport = config.mpv.bs2bSupport or true;
-    youtubeSupport = config.mpv.youtubeSupport or true;
-    cacaSupport = config.mpv.cacaSupport or true;
-    vaapiSupport = config.mpv.vaapiSupport or false;
     libva = libva-full;
   };
```

cc @fuuzetsu @fpletz
