From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.coconut: unpin cpyparsing
Date: Sun, 27 Dec 2026 18:46:02 +0000
Message-ID: <608167.patch.1530f6a4dd8b@nixpkgs.nixlore.dev>
In-Reply-To: <608167@nixpkgs.nixlore.dev>
References: <608167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608167/commits/1530f6a4dd8baf831edfa97c7c6aa14608077149
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coconut/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/coconut/default.nix b/pkgs/development/python-modules/coconut/default.nix
index 27e1419669ea..b6958da90486 100644
--- a/pkgs/development/python-modules/coconut/default.nix
+++ b/pkgs/development/python-modules/coconut/default.nix
@@ -34,6 +34,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "cpyparsing"
+  ];
+
   dependencies = [
     anyio
     async-generator
