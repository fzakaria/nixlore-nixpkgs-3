From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python3Packages.jarowinkler: unpin rapidfuzz
Date: Thu, 17 Dec 2026 22:36:33 +0000
Message-ID: <603980.patch.c90364b321b2@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980/commits/c90364b321b259920340c86ee28f52dce6e88768
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223633.rlPP96e00Q9DfQfQ8aBZCBfcWPWgw-nOPzlQer8I7t4@z>

---
 pkgs/development/python-modules/jarowinkler/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jarowinkler/default.nix b/pkgs/development/python-modules/jarowinkler/default.nix
index 2736b69736b8..f5a2f2898251 100644
--- a/pkgs/development/python-modules/jarowinkler/default.nix
+++ b/pkgs/development/python-modules/jarowinkler/default.nix
@@ -21,9 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-B3upTBNqMyi+CH7Zx04wceEXjGJnr6S3BIl87AQkfbo=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ rapidfuzz ];
+  pythonRelaxDeps = [ "rapidfuzz" ];
+
+  dependencies = [ rapidfuzz ];
 
   nativeCheckInputs = [
     hypothesis
