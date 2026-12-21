From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] hareThirdParty.hare-http: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:31:30 +0000
Message-ID: <605539.patch.f848892ac013@nixpkgs.nixlore.dev>
In-Reply-To: <605539@nixpkgs.nixlore.dev>
References: <605539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605539/commits/f848892ac01355ff98ef0084ade5a1fa577a21f2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/hare-third-party/hare-http/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/hare-third-party/hare-http/default.nix b/pkgs/development/hare-third-party/hare-http/default.nix
index 3d15a3276cd0..2d7133d6095e 100644
--- a/pkgs/development/hare-third-party/hare-http/default.nix
+++ b/pkgs/development/hare-third-party/hare-http/default.nix
@@ -17,7 +17,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-REpU2vqec758lRAXslY36xBmNdrvlvXIRv/n44G7Pn4=";
   };
 
-  nativeBuildInputs = [ hareHook ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    hareHook
+    # hareHook finds libraries for HAREPATH only in nativeBuildInputs
+    hareThirdParty.hare-ev
+  ];
   propagatedBuildInputs = [ hareThirdParty.hare-ev ];
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
