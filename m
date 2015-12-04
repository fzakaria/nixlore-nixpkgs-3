From: "Spencer Whitt" <me@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] bumblebee: use _have not have in bash completion
Date: Fri, 04 Dec 2015 16:19:49 +0000
Message-ID: <11458.patch.28d2ac416eb6@nixpkgs.nixlore.dev>
In-Reply-To: <11458@nixpkgs.nixlore.dev>
References: <11458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11458/commits/28d2ac416eb64426643d3915db81365ecae0d912
X-GitHub-Login: paspanag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #10936
---
 pkgs/tools/X11/bumblebee/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/X11/bumblebee/default.nix b/pkgs/tools/X11/bumblebee/default.nix
index d314c7857ea6..eaf2a8fe65e7 100644
--- a/pkgs/tools/X11/bumblebee/default.nix
+++ b/pkgs/tools/X11/bumblebee/default.nix
@@ -100,6 +100,13 @@ in stdenv.mkDerivation {
 
   patches = [ ./xopts.patch ./nvidia-conf.patch];
 
+  # the have() function is deprecated and not available to bash completions the
+  # way they are currently loaded in NixOS, so use _have. See #10936
+  patchPhase = ''
+    substituteInPlace scripts/bash_completion/bumblebee \
+      --replace "have optirun" "_have optirun"
+  '';
+
   preConfigure = ''
     # Substitute the path to the actual modinfo program in module.c.
     # Note: module.c also calls rmmod and modprobe, but those just have to
