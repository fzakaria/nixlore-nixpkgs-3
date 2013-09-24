From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytest: fix broken config check
Date: Tue, 24 Sep 2013 22:16:29 +0000
Message-ID: <1008.patch.fbc70d158bb7@nixpkgs.nixlore.dev>
In-Reply-To: <1008@nixpkgs.nixlore.dev>
References: <1008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1008/commits/fbc70d158bb72434563d2bb1326d15a53f2fa428
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eae050f0b86d..983be6ab8f62 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1076,7 +1076,7 @@ pythonPackages = modules // import ./python-packages-generated.nix {
 
     propagatedBuildInputs = [ pythonPackages.py ]
       ++ stdenv.lib.optional
-        pkgs.config.pythonPackages.pytest.selenium
+        pkgs.config.pythonPackages.pytest.selenium or false
         pythonPackages.selenium;
 
     meta = with stdenv.lib; {
