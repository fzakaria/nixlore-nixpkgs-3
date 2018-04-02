From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk-2.20: build broken on hydra
Date: Mon, 02 Apr 2018 11:41:35 +0000
Message-ID: <37878.c377912833@nixpkgs.nixlore.dev>
In-Reply-To: <37878@nixpkgs.nixlore.dev>
References: <37878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37878#issuecomment-377912833
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to add the stopgap fix suggested in https://bugs.webkit.org/show_bug.cgi?id=183788#c4? So something like this:
```diff
diff --git a/pkgs/development/libraries/webkitgtk/2.20.nix b/pkgs/development/libraries/webkitgtk/2.20.nix
index 8b44f11ee93..81e9b9855da 100644
--- a/pkgs/development/libraries/webkitgtk/2.20.nix
+++ b/pkgs/development/libraries/webkitgtk/2.20.nix
@@ -60,6 +60,12 @@ stdenv.mkDerivation rec {
   "-DENABLE_GTKDOC=OFF"
   ];
 
+  postConfigure = ''
+    # A stopgap for a non-deterministic build failure when using only one core
+    # Upstream bug: https://bugs.webkit.org/show_bug.cgi?id=183788#c4
+    ninja JavaScriptCoreForwardingHeaders WTFForwardingHeaders
+  '';
+
   NIX_CFLAGS_COMPILE = optionalString stdenv.isDarwin " -lintl";
