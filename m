From: "bbarker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] updating for shell convention
Date: Fri, 05 Dec 2014 05:01:28 +0000
Message-ID: <5229.patch.0e45d106e72b@nixpkgs.nixlore.dev>
In-Reply-To: <5229@nixpkgs.nixlore.dev>
References: <5229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5229/commits/0e45d106e72b978cf4d9e7bf3c25a83bcebc4ada
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dmtcp/1.2.0.nix   | 4 ++--
 pkgs/os-specific/linux/dmtcp/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/dmtcp/1.2.0.nix b/pkgs/os-specific/linux/dmtcp/1.2.0.nix
index c863be14461c..1af3e0043b05 100644
--- a/pkgs/os-specific/linux/dmtcp/1.2.0.nix
+++ b/pkgs/os-specific/linux/dmtcp/1.2.0.nix
@@ -15,9 +15,9 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     substituteInPlace dmtcp/src/dmtcp_coordinator.cpp \
-      --replace /bin/bash /bin/sh
+      --replace /bin/bash ${stdenv.shell}
     substituteInPlace utils/gdb-add-symbol-file \
-      --replace /bin/bash /bin/sh
+      --replace /bin/bash ${stdenv.shell}
     substituteInPlace test/autotest.py \
       --replace /usr/bin/env $(type -p env) \
       --replace /bin/bash $(type -p bash) \
diff --git a/pkgs/os-specific/linux/dmtcp/default.nix b/pkgs/os-specific/linux/dmtcp/default.nix
index 497f88a04c8b..9db18f1f8a87 100644
--- a/pkgs/os-specific/linux/dmtcp/default.nix
+++ b/pkgs/os-specific/linux/dmtcp/default.nix
@@ -15,9 +15,9 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     substituteInPlace dmtcp/src/dmtcp_coordinator.cpp \
-      --replace /bin/bash /bin/sh
+      --replace /bin/bash ${stdenv.shell}
     substituteInPlace utils/gdb-add-symbol-file \
-      --replace /bin/bash /bin/sh
+      --replace /bin/bash ${stdenv.shell}
     substituteInPlace test/autotest.py \
       --replace /usr/bin/env $(type -p env) \
       --replace /bin/bash $(type -p bash) \
