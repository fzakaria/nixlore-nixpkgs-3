From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-fedora: broken
Date: Sat, 15 Aug 2015 10:22:51 +0000
Message-ID: <9260.patch.1f2470e515ea@nixpkgs.nixlore.dev>
In-Reply-To: <9260@nixpkgs.nixlore.dev>
References: <9260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9260/commits/1f2470e515ea4844c2d2382f11a663a69b7144a6
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package has been broken since
http://hydra.nixos.org/build/23735389
---
 pkgs/top-level/python-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd91cd41c38f..346e4d928e5b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10698,7 +10698,8 @@ let
       sha256 = "1g05bh7d5d0gzrlnhpnca7jpqbgs2rgnlzzbvzzxmdbmlkqi3mws";
     };
     propagatedBuildInputs = with self; [ kitchen requests bunch paver ];
-    doCheck = false;
+    broken = true;
+    disabled = true;
   });
 
   python_simple_hipchat = buildPythonPackage rec {
