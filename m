From: "Martin Bornhold" <martin@rhodecode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] flake8: Add missing test dependencies.
Date: Fri, 30 Sep 2016 12:18:48 +0000
Message-ID: <19104.patch.0675eb1b5d82@nixpkgs.nixlore.dev>
In-Reply-To: <19104@nixpkgs.nixlore.dev>
References: <19104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19104/commits/0675eb1b5d82e986589e3fc6ed5ebf1b798c0e7e
X-GitHub-Login: mbld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cbc5a83626c3..0e69b4e5a578 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10517,7 +10517,7 @@ in modules // {
       sha256 = "03cpdrjxh0fyi2qpdxbbrmxw7whiq3xr3p958gr6yzghk34i1hml";
     };
 
-    buildInputs = with self; [ nose mock ];
+    buildInputs = with self; [ nose mock pytestrunner pytest ];
     propagatedBuildInputs = with self; [ pyflakes pep8 mccabe enum34 configparser pycodestyle ];
 
     patches = [
