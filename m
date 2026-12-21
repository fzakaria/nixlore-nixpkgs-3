From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] plan9port-wayland: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:52:34 +0000
Message-ID: <605511.patch.b5d5343b542c@nixpkgs.nixlore.dev>
In-Reply-To: <605511@nixpkgs.nixlore.dev>
References: <605511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605511/commits/b5d5343b542c12055dc6e6e0a3b1b91f1b11b737
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pl/plan9port-wayland/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plan9port-wayland/package.nix b/pkgs/by-name/pl/plan9port-wayland/package.nix
index 041a9990210c..4464348b0906 100644
--- a/pkgs/by-name/pl/plan9port-wayland/package.nix
+++ b/pkgs/by-name/pl/plan9port-wayland/package.nix
@@ -38,10 +38,14 @@ stdenv.mkDerivation {
     EOF
   '';
 
-  nativeBuildInputs = [ ed ];
-  buildInputs = [
+  strictDeps = true;
+  __structuredAttrs = true;
+  nativeBuildInputs = [
+    ed
     perl
     which
+  ];
+  buildInputs = [
     wayland
     libxkbcommon
   ];
