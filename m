From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] disable tests for pythonPackages.trollius
Date: Wed, 10 Jun 2015 08:09:19 +0000
Message-ID: <8261.patch.fa2f0274942c@nixpkgs.nixlore.dev>
In-Reply-To: <8261@nixpkgs.nixlore.dev>
References: <8261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8261/commits/fa2f0274942c5eb43e6503284b6d81710eb3a745
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7af8b7e00521..e2e35a1aa049 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15795,6 +15795,8 @@ let
       sed -i -e "s|test_env_var_debug|skip_test_env_var_debug|" tests/test_tasks.py
     '';
 
+    doCheck = !stdenv.isDarwin;
+
     meta = {
       description = "Port of the Tulip project (asyncio module, PEP 3156) on Python 2";
       homepage = "https://bitbucket.org/enovance/trollius";
