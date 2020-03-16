From: "Manish Kukreja" <mkukreja@adhb.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] added meta info
Date: Mon, 16 Mar 2020 02:44:07 +0000
Message-ID: <82706.patch.e29b4f87773d@nixpkgs.nixlore.dev>
In-Reply-To: <82706@nixpkgs.nixlore.dev>
References: <82706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82706/commits/e29b4f87773d866952043d7a710912b14efc73ad
X-GitHub-Login: maksteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  |  5 +++++
 pkgs/tools/misc/wfdb/default.nix | 12 +++++++++++-
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 574619b2b31f..028db4cf52b8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8191,6 +8191,11 @@
     githubId = 474343;
     name = "Xavier Zwirtz";
   };
+  maksteel = {
+    email = "kukreja.m@gmail.com";
+    github = "maksteel";
+    name = "Manish Kukreja";
+  };
 }
 
   
diff --git a/pkgs/tools/misc/wfdb/default.nix b/pkgs/tools/misc/wfdb/default.nix
index 27abd7ad23e7..08bfb7e1906a 100644
--- a/pkgs/tools/misc/wfdb/default.nix
+++ b/pkgs/tools/misc/wfdb/default.nix
@@ -11,4 +11,14 @@ stdenv.mkDerivation {
         sha256 = "6a76da12746a51bfcd1a87461c9578b6eef741933c83d7a5e5b16f605b44afdc";
   };
   system = builtins.currentSystem;
-}
\ No newline at end of file
+  meta = with stdenv.lib; {
+  description = "A library for reading and writing files in the formats used by PhysioBank databases";
+  longDescription = ''
+    This is a set of functions (subroutines) for reading and writing files in the formats used by PhysioBank databases (among others). The WFDB library is LGPLed, and can be used by programs written in ANSI/ISO C, K&R C, C++, or Fortran, running under any operating system for which an ANSI/ISO or K&R C compiler is available, including all versions of Unix, MS-DOS, MS-Windows, the Macintosh OS, and VMS.
+  '';
+  homepage = https://archive.physionet.org/physiotools/wfdb.shtml;
+  license = licenses.lgpl2;
+  maintainers = [ maintainers.maksteel ];
+  platforms = platforms.all;
+};
+}
