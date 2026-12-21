From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] asciidoctorj: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 14:06:44 +0000
Message-ID: <605557.patch.12e4baa7fa04@nixpkgs.nixlore.dev>
In-Reply-To: <605557@nixpkgs.nixlore.dev>
References: <605557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605557/commits/12e4baa7fa04f29947c3e900b07a883faf6a7175
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/as/asciidoctorj/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/as/asciidoctorj/package.nix b/pkgs/by-name/as/asciidoctorj/package.nix
index 71c270ba314e..cde883d0dc58 100644
--- a/pkgs/by-name/as/asciidoctorj/package.nix
+++ b/pkgs/by-name/as/asciidoctorj/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  bashNonInteractive,
   jdk,
   makeWrapper,
 }:
@@ -15,8 +16,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-LzmROgzHnUZaK6uKxMUoM9/3q1wmBDlU0THfOOdUgcY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  buildInputs = [
+    bashNonInteractive # Shebang of asciidoctorj
+  ];
+
   installPhase = ''
     rm bin/asciidoctorj.bat
     cp -r . $out
