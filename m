From: "Yurii Rashkovskii" <yrashk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tlwg: init at 0.6.4
Date: Tue, 28 Nov 2017 04:18:00 +0000
Message-ID: <32133.patch.825284a3ea21@nixpkgs.nixlore.dev>
In-Reply-To: <32133@nixpkgs.nixlore.dev>
References: <32133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32133/commits/825284a3ea21bc983b96a579dfc3e5c265a6cff6
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A collection of Thai scalable fonts available under free licenses
---
 pkgs/data/fonts/tlwg/default.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/data/fonts/tlwg/default.nix

diff --git a/pkgs/data/fonts/tlwg/default.nix b/pkgs/data/fonts/tlwg/default.nix
new file mode 100644
index 000000000000..35964d7c64f8
--- /dev/null
+++ b/pkgs/data/fonts/tlwg/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchgit, autoconf, automake, git, fontforge }:
+
+stdenv.mkDerivation rec {
+  name = "tlwg-${version}";
+  version = "0.6.4";
+
+  src = fetchgit {
+   url = "https://github.com/tlwg/fonts-tlwg";
+   rev = "v${version}";
+   sha256 = "1agvarmcy467y1nk670j3vffgx7ihld4z1l2fpyhbybzqwdp708k";
+   leaveDotGit = true;
+  };
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  buildInputs = [ autoconf automake fontforge git ];
+
+  meta = with stdenv.lib; {
+    description = "A collection of Thai scalable fonts available under free licenses";
+    homepage = https://linux.thai.net/projects/fonts-tlwg;
+    license = [ licenses.gpl2 licenses.publicDomain licenses.lppl13c licenses.free ];
+    platforms = platforms.unix;
+    maintainers = [ maintainers.yrashk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3a510d0a1af..24fa858c870c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20041,4 +20041,6 @@ with pkgs;
   };
 
   wal-g = callPackage ../tools/backup/wal-g {};
+
+  tlwg = callPackage ../data/fonts/tlwg { };
 }
