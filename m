From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] xinit: use the system xserverrc
Date: Sun, 16 Feb 2020 14:23:12 +0000
Message-ID: <80272.patch.03ad5eda72f1@nixpkgs.nixlore.dev>
In-Reply-To: <80272@nixpkgs.nixlore.dev>
References: <80272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80272/commits/03ad5eda72f10eb5ac8b930a7360602ab16eaf39
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously it'd try to use the one in its output path which is read-only of
course
---
 pkgs/servers/x11/xorg/overrides.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index c6fe55ad9f75..af387c788bfb 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -760,6 +760,9 @@ self: super:
     prePatch = ''
       sed -i 's|^defaultserverargs="|&-logfile \"$HOME/.xorg.log\"|p' startx.cpp
     '';
+    postFixup = ''
+      substituteInPlace $out/bin/startx --replace $out/etc/X11/xinit/xserverrc /etc/X11/xinit/xserverrc
+    '';
   });
 
   xf86videointel = super.xf86videointel.overrideAttrs (attrs: {
