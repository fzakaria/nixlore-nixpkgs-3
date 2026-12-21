From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] malcontent: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:08:36 +0000
Message-ID: <605482.patch.9e05505a4187@nixpkgs.nixlore.dev>
In-Reply-To: <605482@nixpkgs.nixlore.dev>
References: <605482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605482/commits/9e05505a4187f3912f86630b2b8f288167dac881
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/libraries/malcontent/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/malcontent/default.nix b/pkgs/development/libraries/malcontent/default.nix
index 41e96c439e27..ae6a1ec8874a 100644
--- a/pkgs/development/libraries/malcontent/default.nix
+++ b/pkgs/development/libraries/malcontent/default.nix
@@ -49,6 +49,9 @@ stdenv.mkDerivation rec {
     ./better-separation.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
