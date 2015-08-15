From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-fedora: 0.3.33 -> 0.4.0
Date: Sat, 15 Aug 2015 10:22:52 +0000
Message-ID: <9260.patch.24397cc01cb7@nixpkgs.nixlore.dev>
In-Reply-To: <9260@nixpkgs.nixlore.dev>
References: <9260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9260/commits/24397cc01cb72975cd757ecdc0b9487f8c30d0d5
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken though:
AttributeError: 'module' object has no attribute '_vendor'
---
 pkgs/top-level/python-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 346e4d928e5b..febc26f9570b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10690,12 +10690,13 @@ let
   };
 
   python_fedora = buildPythonPackage (rec {
-    name = "python-fedora-0.3.33";
+    version = "0.4.0";
+    name = "python-fedora-${version}";
     meta.maintainers = with maintainers; [ mornfall ];
 
     src = pkgs.fetchurl {
-      url = "https://fedorahosted.org/releases/p/y/python-fedora/${name}.tar.gz";
-      sha256 = "1g05bh7d5d0gzrlnhpnca7jpqbgs2rgnlzzbvzzxmdbmlkqi3mws";
+      url = "https://pypi.python.org/packages/source/p/python-fedora/${name}.tar.gz";
+      sha256 = "464d0223ee2ebe97072afd6c47e4c6a3faa6beeeea4615029972626d241cbe0d";
     };
     propagatedBuildInputs = with self; [ kitchen requests bunch paver ];
     broken = true;
