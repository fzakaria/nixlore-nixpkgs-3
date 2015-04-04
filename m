From: "Damien Cassou" <damien.cassou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaa-* and mmpython not on py3k and pypy anymore
Date: Sat, 04 Apr 2015 19:47:49 +0000
Message-ID: <7167.patch.8e7f1f1c02ac@nixpkgs.nixlore.dev>
In-Reply-To: <7167@nixpkgs.nixlore.dev>
References: <7167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7167/commits/8e7f1f1c02ac7707b0d1064b4dfa5792da18388b
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0237d81ed788..4cdae4ad2f76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8931,6 +8931,8 @@ let
       name = "${name}.tar.gz";
     };
 
+    disabled = isPyPy || isPy3k;
+
     meta = with stdenv.lib; {
       description = "Media Meta Data retrieval framework";
       homepage = http://sourceforge.net/projects/mmpython/;
@@ -8950,6 +8952,8 @@ let
 
     doCheck = false;
 
+    disabled = isPyPy || isPy3k;
+
     # Same as in buildPythonPackage except that it does not pass --old-and-unmanageable
     installPhase = ''
       runHook preInstall
@@ -8988,6 +8992,8 @@ let
 
     buildInputs = [ pkgs.libdvdread ];
 
+    disabled = isPyPy || isPy3k;
+
     # Same as in buildPythonPackage except that it does not pass --old-and-unmanageable
     installPhase = ''
       runHook preInstall
