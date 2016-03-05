From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: init at 1.4.6
Date: Sat, 05 Mar 2016 06:37:53 +0000
Message-ID: <13667.c192593115@nixpkgs.nixlore.dev>
In-Reply-To: <13667@nixpkgs.nixlore.dev>
References: <13667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13667#issuecomment-192593115
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch I got it working:

```
diff --git a/pkgs/applications/graphics/ahoviewer/default.nix b/pkgs/applications/graphics/ahoviewer/default.nix
index 1619603..a1fecd1 100644
--- a/pkgs/applications/graphics/ahoviewer/default.nix
+++ b/pkgs/applications/graphics/ahoviewer/default.nix
@@ -9,14 +9,18 @@ stdenv.mkDerivation {
     rev = "414cb91d66d96fab4b48593a7ef4d9ad461306aa";
     sha256 = "081jgfmbwf2av0cn229cf4qyv6ha80ridymsgwq45124b78y2bmb";
   };
-  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+  nativeBuildInputs = [ autoreconfHook pkgconfig makeWrapper ];
   buildInputs = [ glibmm libconfig gtkmm glibmm libxml2 gst_all_1.gstreamer
-                  libsecret curl unrar libzip ];
-  propagatedBuildInputs = with gst_all_1; 
-                          [ gst-plugins-good gst-plugins-bad
-                            gst-libav ];
+                  libsecret curl unrar libzip
+                ]
+             ++ (with gst_all_1;
+                [ gst-plugins-base gst-plugins-bad ]);
   prePatch = ''patchShebangs version.sh'';
   configureFlags = "--enable-gst";
+  postInstall = ''
+    wrapProgram $out/bin/ahoviewer \
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
+  '';
   meta = {
     homepage = "https://github.com/ahodesuka/ahoviewer";
     description = "A GTK2 image viewer, manga reader, and booru browser";
```

Haven't tested it extensively, though. Also I've noticed that `libunrar` was not found because we haven't built it -- I fixed that in https://github.com/NixOS/nixpkgs/commit/9e9a2f10966ab3889b523032ce83cf8c3b0698a8 .

EDIT: The problem was in absence of `gst-plugins-base` -- from `configure.ac` it needs it and `gst-plugins-bad`. I've removed `gst-plugins-good` and `gst-libav` because they aren't mentioned in the file -- but maybe I got it wrong.
