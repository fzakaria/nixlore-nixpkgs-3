From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/29] Remove cryopid
Date: Fri, 04 Nov 2016 02:11:39 +0000
Message-ID: <20142.patch.20c298064046@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/20c29806404679faaeb9f77520ea5cdf46c50f1c
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer builds / exists
---
 pkgs/os-specific/linux/cryopid/default.nix | 39 ----------------------
 pkgs/top-level/all-packages.nix            |  2 --
 2 files changed, 41 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/cryopid/default.nix

diff --git a/pkgs/os-specific/linux/cryopid/default.nix b/pkgs/os-specific/linux/cryopid/default.nix
deleted file mode 100644
index 0cb64bcc9753..000000000000
--- a/pkgs/os-specific/linux/cryopid/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{stdenv, fetchurl, zlibStatic}:
-
-let
-
-  pname = "cryopid";
-  version = "20090908";
-  revision = "7da69201d50e";
-
-in
-
-stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "https://sharesource.org/hg/cryopid/archive/${revision}.tar.bz2";
-    sha256 = "908a4b1cb26322ee25afe13ff59e0d86f669538cb4583766b15ca79fda6c69ca";
-  };
-
-  buildInputs = [ zlibStatic ];
-
-  preBuild = "cd src";
-
-  installPhase = "mkdir -p $out/bin; cp cryopid $out/bin";
-
-  meta = {
-    description = "A process freezer for Linux";
-    longDescription = ''
-      CryoPID allows you to capture the state of a running process in Linux
-      and save it to a file.  This file can then be used to resume the process
-      later on, either after a reboot or even on another machines.
-    '';
-    homepage = http://sharesource.org/project/cryopid;
-    license = ''
-      Modified BSD license (without advertising clause).  CryoPID ships with
-      and links against the dietlibc library, which is distributed under the
-      GNU General Public Licence, version 2.
-    '';
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2651abd99694..8b7a1afbea57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10566,8 +10566,6 @@ in
 
   cpufrequtils = callPackage ../os-specific/linux/cpufrequtils { };
 
-  cryopid = callPackage ../os-specific/linux/cryopid { };
-
   criu = callPackage ../os-specific/linux/criu { };
 
   cryptsetup = callPackage ../os-specific/linux/cryptsetup { };
