From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cardo: set __structuredAttrs, strictDeps
Date: Fri, 01 Jan 2027 22:27:37 +0000
Message-ID: <610324.patch.538845f44b0c@nixpkgs.nixlore.dev>
In-Reply-To: <610324@nixpkgs.nixlore.dev>
References: <610324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610324/commits/538845f44b0c8f7bded1d7e057ab84fbff0ef777
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cardo/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/cardo/package.nix b/pkgs/by-name/ca/cardo/package.nix
index 87764c3265f8..e21f7eba4dab 100644
--- a/pkgs/by-name/ca/cardo/package.nix
+++ b/pkgs/by-name/ca/cardo/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation {
   pname = "cardo";
   version = "1.04";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchzip {
     url = "https://scholarsfonts.net/cardo104.zip";
     stripRoot = false;
