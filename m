From: "Daniel Vianna" <dmlvianna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] add pytest to buildInputs -- build dependency
Date: Wed, 12 Jun 2019 02:04:58 +0000
Message-ID: <63007.patch.cfd470dc5f88@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007/commits/cfd470dc5f88e1d19f2bae44e70bf21afbe3e8fc
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-watch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
index 5d87c64dfd35..4353180d3a1e 100644
--- a/pkgs/development/python-modules/pytest-watch/default.nix
+++ b/pkgs/development/python-modules/pytest-watch/default.nix
@@ -18,6 +18,7 @@ buildPythonPackage rec {
 
   # No Tests
   doCheck = false;
+  buildInputs = [ pytest ];
   propagatedBuildInputs = [ colorama docopt watchdog ];
   
   meta = with lib; {
