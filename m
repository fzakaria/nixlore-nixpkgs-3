From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slurm: Fix CVE-2018-7033
Date: Sun, 29 Apr 2018 04:32:16 +0000
Message-ID: <39667.patch.1daa4050ac22@nixpkgs.nixlore.dev>
In-Reply-To: <39667@nixpkgs.nixlore.dev>
References: <39667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39667/commits/1daa4050ac22d14651a6c30e6a93a88bd8700ab5
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/computing/slurm/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
index 3b695c46e777..ccda1277875c 100644
--- a/pkgs/servers/computing/slurm/default.nix
+++ b/pkgs/servers/computing/slurm/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, libtool, curl, python, munge, perl, pam, openssl
+{ stdenv, fetchurl, fetchpatch, pkgconfig, libtool, curl, python, munge, perl, pam, openssl
 , ncurses, mysql, gtk2, lua, hwloc, numactl
 }:
 
@@ -11,6 +11,15 @@ stdenv.mkDerivation rec {
     sha256 = "0w8v7fzbn7b3f9kg6lcj2jpkzln3vcv9s2cz37xbdifz0m2p1x7s";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/SchedMD/slurm/commit/db468895240ad6817628d07054fe54e71273b2fe.patch";
+      sha256 = "06l3qcqs9isjz3kyv2x3nfjpvfnw720aw4qspbx0fs4jr3if6waa";
+      name = "CVE-2018-7033.patch";
+      excludes = [ "NEWS" ];
+    })
+  ];
+
   outputs = [ "out" "dev" ];
 
   # nixos test fails to start slurmd with 'undefined symbol: slurm_job_preempt_mode'
