From: "Matt Melling" <mattmelling@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python37Packages.textacy: fixing broken ftfy dependency restriction
Date: Thu, 18 Jul 2019 12:35:23 +0000
Message-ID: <65022.patch.09cef67af759@nixpkgs.nixlore.dev>
In-Reply-To: <65022@nixpkgs.nixlore.dev>
References: <65022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65022/commits/09cef67af759462ced049ed0bc7847cd7e4ef6b5
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textacy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/textacy/default.nix b/pkgs/development/python-modules/textacy/default.nix
index 05121f2b9b28..d0c499b24a3c 100644
--- a/pkgs/development/python-modules/textacy/default.nix
+++ b/pkgs/development/python-modules/textacy/default.nix
@@ -54,7 +54,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "'ftfy>=4.2.0,<5.0.0'," "'ftfy>=5.0.0',"
+      --replace 'ftfy>=4.2.0,<5.0.0' 'ftfy>=5.0.0'
   '';
 
   doCheck = false;  # tests want to download data files
