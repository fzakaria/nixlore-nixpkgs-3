From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] insert-dylib: enable strictDeps and __structuredAttrs
Date: Sun, 27 Dec 2026 00:57:25 +0000
Message-ID: <607836.patch.f56d2c8925dc@nixpkgs.nixlore.dev>
In-Reply-To: <607836@nixpkgs.nixlore.dev>
References: <607836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607836/commits/f56d2c8925dcdcd1eab911c07eb11542b7b3c9bd
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/in/insert-dylib/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/insert-dylib/package.nix b/pkgs/by-name/in/insert-dylib/package.nix
index 6dff0b815e38..b728e22e66a6 100644
--- a/pkgs/by-name/in/insert-dylib/package.nix
+++ b/pkgs/by-name/in/insert-dylib/package.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation {
     hash = "sha256-y5acUJHWbGrj9WVkxLBtMYwftMKfCfxFEQms1ZwASF4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildPhase = ''
     runHook preBuild
 
