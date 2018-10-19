From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.affinity: works under py3, only checks are broken
Date: Fri, 19 Oct 2018 04:47:46 +0000
Message-ID: <48695.patch.793f5a3bdf8a@nixpkgs.nixlore.dev>
In-Reply-To: <48695@nixpkgs.nixlore.dev>
References: <48695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48695/commits/793f5a3bdf8afe406d5993d3d619ce5e662358ab
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/affinity/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/affinity/default.nix b/pkgs/development/python-modules/affinity/default.nix
index 4eaaf56b441f..1b86ccba3c6c 100644
--- a/pkgs/development/python-modules/affinity/default.nix
+++ b/pkgs/development/python-modules/affinity/default.nix
@@ -5,7 +5,7 @@ buildPythonPackage rec {
   version = "0.1.0";
 
   # syntax error
-  disabled = isPy3k;
+  doCheck = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
