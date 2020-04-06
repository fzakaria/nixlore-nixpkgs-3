From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/33] xorg.libXScrnSaver: add utilmacros and malloc 0
Date: Mon, 06 Apr 2020 01:51:05 +0000
Message-ID: <84415.patch.777a2b4c56d7@nixpkgs.nixlore.dev>
In-Reply-To: <84415@nixpkgs.nixlore.dev>
References: <84415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84415/commits/777a2b4c56d7c3658771a0109acabaec92997db8
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 58ebc6d984ee..7a58210b0515 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -258,6 +258,12 @@ self: super:
     outputs = [ "out" "dev" "devdoc" ];
   });
 
+  libXScrnSaver = super.libXScrnSaver.overrideAttrs (attrs: {
+    buildInputs = with self; attrs.buildInputs ++ [ utilmacros ];
+    configureFlags = attrs.configureFlags or []
+      ++ malloc0ReturnsNullCrossFlag;
+  });
+
   libXv = super.libXv.overrideAttrs (attrs: {
     outputs = [ "out" "dev" "devdoc" ];
     configureFlags = attrs.configureFlags or []
