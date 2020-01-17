From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3.pkgs.postorius: use checkInputs
Date: Fri, 17 Jan 2020 03:31:54 +0000
Message-ID: <77857.patch.e51dbf10fbae@nixpkgs.nixlore.dev>
In-Reply-To: <77857@nixpkgs.nixlore.dev>
References: <77857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77857/commits/e51dbf10fbae85618c4dd8a5afb61b55eec87a98
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailman/postorius.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/mailman/postorius.nix b/pkgs/servers/mail/mailman/postorius.nix
index 871f2ea244dd..e2e729b6e670 100644
--- a/pkgs/servers/mail/mailman/postorius.nix
+++ b/pkgs/servers/mail/mailman/postorius.nix
@@ -11,8 +11,8 @@ buildPythonPackage rec {
     sha256 = "1722lnscxfl8wdigf5d80d1qmd5gblr439wa989jxlww0wkjg9fl";
   };
 
-  buildInputs = [ beautifulsoup4 vcrpy mock ];
   propagatedBuildInputs = [ django-mailman3 ];
+  checkInputs = [ beautifulsoup4 vcrpy mock ];
 
   checkPhase = ''
     cd $NIX_BUILD_TOP/$sourceRoot
