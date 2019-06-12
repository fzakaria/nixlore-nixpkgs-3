From: "Daniel Vianna" <dmlvianna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] pytest-watch: fix buildInputs and propagatedBuildInputs
Date: Wed, 12 Jun 2019 02:04:43 +0000
Message-ID: <63007.patch.babb36856373@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007/commits/babb36856373c1a85f113cc3c3a911f6b6561e8b
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-watch/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
index 88b2944e3a17..206385b9b4f7 100644
--- a/pkgs/development/python-modules/pytest-watch/default.nix
+++ b/pkgs/development/python-modules/pytest-watch/default.nix
@@ -16,7 +16,8 @@ buildPythonPackage rec {
   };
 
   doCheck = true;
-  buildInputs = with pythonPackages; [ colorama docopt pytest watchdog ];
+  buildInputs = with pythonPackages; [ pytest ];
+  propagatedBuildInputs = with pythonPackages; [ colorama docopt watchdog ];
   
   meta = with lib; {
     homepage = "https://github.com/joeyespo/pytest-watch";
