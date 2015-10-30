From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python mock: enable for python 3.5
Date: Fri, 30 Oct 2015 10:13:46 +0000
Message-ID: <10714.patch.9a1b6429427d@nixpkgs.nixlore.dev>
In-Reply-To: <10714@nixpkgs.nixlore.dev>
References: <10714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10714/commits/9a1b6429427ddb0912d698832cc893de7a261ddb
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5935f9f2a816..8dedca9a8e59 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8897,7 +8897,6 @@ let
 
   mock = buildPythonPackage (rec {
     name = "mock-1.3.0";
-    disabled = isPy35;
 
     src = pkgs.fetchurl {
       url = "http://pypi.python.org/packages/source/m/mock/${name}.tar.gz";
