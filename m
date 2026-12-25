From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] f1_8: set __structuredAttrs, strictDeps
Date: Fri, 25 Dec 2026 23:37:22 +0000
Message-ID: <607445.patch.e8161c3695f2@nixpkgs.nixlore.dev>
In-Reply-To: <607445@nixpkgs.nixlore.dev>
References: <607445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607445/commits/e8161c3695f2c3d8c975ec771870c19b6bf28bcf
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f1/f1_8/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/f1/f1_8/package.nix b/pkgs/by-name/f1/f1_8/package.nix
index b66e2729ff35..6fda14ef75bc 100644
--- a/pkgs/by-name/f1/f1_8/package.nix
+++ b/pkgs/by-name/f1/f1_8/package.nix
@@ -13,6 +13,9 @@ stdenvNoCC.mkDerivation {
   pname = "f1_8";
   version = "${majorVersion}.${minorVersion}";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchzip {
     url = "https://note.com/api/v2/attachments/download/d83b2c4ec63d7826acaa76725d261ff4";
     hash = "sha256-pe1G8WeFAo+KYjjsNwn0JmtXFn9QugE1SeGwaqnl1F0=";
