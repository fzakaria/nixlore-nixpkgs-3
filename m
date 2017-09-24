From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System Shock 2 on Steam doesn't run
Date: Sun, 24 Sep 2017 16:46:36 +0000
Message-ID: <29709.c331722772@nixpkgs.nixlore.dev>
In-Reply-To: <29709@nixpkgs.nixlore.dev>
References: <29709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29709#issuecomment-331722772
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That symbol used by libGL is from libxcb.  I might be missing something as I haven't looked into it properly, but possibly:
```diff
diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 0c59821bdd2..c1892762edd 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -53,6 +53,7 @@ in buildFHSUserEnv rec {
     xlibs.libXext
     xlibs.libX11
     xlibs.libXfixes
+    xlibs.libxcb
 
     # Not formally in runtime but needed by some games
     gst_all_1.gstreamer
```

The strangest thing to me is why libGL in steam seems working for others....
