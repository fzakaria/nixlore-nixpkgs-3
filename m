From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi build fails
Date: Wed, 13 May 2020 13:32:32 +0000
Message-ID: <86770.c627988963@nixpkgs.nixlore.dev>
In-Reply-To: <86770@nixpkgs.nixlore.dev>
References: <86770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86770#issuecomment-627988963
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant bit of the error is:  **`Could NOT find XRandR (missing: XRANDR_INCLUDE_DIR)`**.

From the looks of it the include files for `libXrandr` are in the `libXrandr.dev` derivation, so I've been able to fix it on `master` with the following:

```diff
diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
index e4da20c8487..1ef3c9ee70f 100644
--- a/pkgs/applications/video/kodi/default.nix
+++ b/pkgs/applications/video/kodi/default.nix
@@ -179,8 +179,8 @@ in stdenv.mkDerivation {
       # libdvdcss libdvdnav libdvdread
     ]
     ++ lib.optional x11Support [
-      libX11 xorgproto libXt libXmu libXext libXdmcp
-      libXinerama libXrandr libXtst libXfixes
+      libX11 xorgproto libXt libXmu libXext.dev libXdmcp
+      libXinerama libXrandr.dev libXtst libXfixes
     ]
     ++ lib.optional  dbusSupport     dbus
     ++ lib.optional joystickSupport cwiid
```

(I also had to use `libXext.dev` so that `dpms.h` could be found too.)

The main question I have is, is this diff the best way to fix the issue?
