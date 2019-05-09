From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] certbot: simplify, NFC
Date: Thu, 09 May 2019 17:50:08 +0000
Message-ID: <61203.patch.3d7d775dd9a5@nixpkgs.nixlore.dev>
In-Reply-To: <61203@nixpkgs.nixlore.dev>
References: <61203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61203/commits/3d7d775dd9a501a48ae0a159cce57bf7e44b09c5
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/certbot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
index a9505bcc46f9..7ed79075c5fb 100644
--- a/pkgs/tools/admin/certbot/default.nix
+++ b/pkgs/tools/admin/certbot/default.nix
@@ -41,7 +41,7 @@ python3Packages.buildPythonApplication rec {
   '';
 
   checkInputs = with python3Packages; [ pytest pyyaml ];
-  doCheck = false /* integration tests want 'docker', not sure how to disable */ && !stdenv.isDarwin; # On Hydra Darwin tests fail with "Too many open files".
+  doCheck = false /* integration tests want 'docker', not sure how to disable */;
 
   meta = with stdenv.lib; {
     homepage = src.meta.homepage;
