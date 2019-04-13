From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adoptopenjdk: add version 12
Date: Sat, 13 Apr 2019 09:30:58 +0000
Message-ID: <59386.patch.1a9d9162d648@nixpkgs.nixlore.dev>
In-Reply-To: <59386@nixpkgs.nixlore.dev>
References: <59386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59386/commits/1a9d9162d6486a4814bd08b49eede0683815c70c
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../adoptopenjdk-bin/generate-sources.py      |   2 +-
 .../adoptopenjdk-bin/jdk12-darwin.nix         |   9 ++
 .../adoptopenjdk-bin/jdk12-linux.nix          |   9 ++
 .../compilers/adoptopenjdk-bin/sources.json   | 110 +++++++++++++++++-
 pkgs/top-level/all-packages.nix               |  19 +++
 5 files changed, 146 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/compilers/adoptopenjdk-bin/jdk12-darwin.nix
 create mode 100644 pkgs/development/compilers/adoptopenjdk-bin/jdk12-linux.nix

diff --git a/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py b/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
index 40b690048eba..89ad1852738d 100755
--- a/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
+++ b/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
@@ -6,7 +6,7 @@ import re
 import requests
 import sys
 
-releases = ["openjdk11"]
+releases = ["openjdk11", "openjdk12"]
 oses = ["mac", "linux"]
 types = ["jre", "jdk"]
 impls = ["hotspot", "openj9"]
diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk12-darwin.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk12-darwin.nix
new file mode 100644
index 000000000000..82fc6c3e3dc5
--- /dev/null
+++ b/pkgs/development/compilers/adoptopenjdk-bin/jdk12-darwin.nix
@@ -0,0 +1,9 @@
+let
+  sources = builtins.fromJSON (builtins.readFile ./sources.json);
+in
+{
+  jdk-hotspot = import ./jdk-darwin-base.nix sources.openjdk12.mac.jdk.hotspot;
+  jre-hotspot = import ./jdk-darwin-base.nix sources.openjdk12.mac.jre.hotspot;
+  jdk-openj9 = import ./jdk-darwin-base.nix sources.openjdk12.mac.jdk.openj9;
+  jre-openj9 = import ./jdk-darwin-base.nix sources.openjdk12.mac.jre.openj9;
+}
diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk12-linux.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk12-linux.nix
new file mode 100644
index 000000000000..a9d72cd73f1f
--- /dev/null
+++ b/pkgs/development/compilers/adoptopenjdk-bin/jdk12-linux.nix
@@ -0,0 +1,9 @@
+let
+  sources = builtins.fromJSON (builtins.readFile ./sources.json);
+in
+{
+  jdk-hotspot = import ./jdk-linux-base.nix sources.openjdk12.linux.jdk.hotspot;
+  jre-hotspot = import ./jdk-linux-base.nix sources.openjdk12.linux.jre.hotspot;
+  jdk-openj9 = import ./jdk-linux-base.nix sources.openjdk12.linux.jdk.openj9;
+  jre-openj9 = import ./jdk-linux-base.nix sources.openjdk12.linux.jre.openj9;
+}
diff --git a/pkgs/development/compilers/adoptopenjdk-bin/sources.json b/pkgs/development/compilers/adoptopenjdk-bin/sources.json
index 32ace2a817a0..3981c55e62c6 100644
--- a/pkgs/development/compilers/adoptopenjdk-bin/sources.json
+++ b/pkgs/development/compilers/adoptopenjdk-bin/sources.json
@@ -5,7 +5,7 @@
         "hotspot": {
           "aarch64": {
             "build": "7",
-            "sha256": "ac367f3261fb53508c07f7eeb767b11ab53681b7613b81b6b7030c4db00b1aa8",
+            "sha256": "894a846600ddb0df474350037a2fb43e3343dc3606809a20c65e750580d8f2b9",
             "url": "https://github.com/AdoptOpenJDK/openjdk11-binaries/releases/download/jdk-11.0.3%2B7/OpenJDK11U-jdk_aarch64_linux_hotspot_11.0.3_7.tar.gz",
             "version": "11.0.3"
           },
@@ -33,7 +33,7 @@
         "hotspot": {
           "aarch64": {
             "build": "7",
-            "sha256": "4af5b7d6678d03f2207029a7c610d81b1f016462c1dfcd8153a227b1df973a42",
+            "sha256": "de31fab70640c6d5099de5fc8fa8b4d6b484a7352fa48a9fafbdc088ca708564",
             "url": "https://github.com/AdoptOpenJDK/openjdk11-binaries/releases/download/jdk-11.0.3%2B7/OpenJDK11U-jre_aarch64_linux_hotspot_11.0.3_7.tar.gz",
             "version": "11.0.3"
           },
@@ -104,5 +104,111 @@
         }
       }
     }
+  },
+  "openjdk12": {
+    "linux": {
+      "jdk": {
+        "hotspot": {
+          "aarch64": {
+            "build": "12",
+            "sha256": "b1d58d593ac4c1b2d5dab0e8302ed4e07d5281c6c0cf1413b1604269bedec9c5",
+            "url": "https://github.com/AdoptOpenJDK/openjdk12-binaries/releases/download/jdk-12.0.1%2B12/OpenJDK12U-jdk_aarch64_linux_hotspot_12.0.1_12.tar.gz",
+            "version": "12.0.1"
+          },
+          "packageType": "jdk",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "12",
+            "sha256": "dd3fdf3771a05a010029c1cf1aef516928eab55d6f5eb019008875e9ccbc8337",
+            "url": "https://github.com/AdoptOpenJDK/openjdk12-binaries/releases/download/jdk-12.0.1%2B12/OpenJDK12U-jdk_x64_linux_hotspot_12.0.1_12.tar.gz",
+            "version": "12.0.1"
+          }
+        },
+        "openj9": {
+          "packageType": "jdk",
+          "vmType": "openj9",
+          "x86_64": {
+            "build": "12",
+            "sha256": "78091b44f3e2350888f0c73c9eb8f98dbc6fcb55b04692b067070c02bfeb4ec1",
+            "url": "https://github.com/AdoptOpenJDK/openjdk12-binaries/releases/download/jdk-12.0.1%2B12_openj9-0.14.1/OpenJDK12U-jdk_x64_linux_openj9_12.0.1_12_openj9-0.14.1.tar.gz",
+            "version": "12.0.1"
+          }
+        }
+      },
+      "jre": {
+        "hotspot": {
+          "aarch64": {
+            "build": "12",
+            "sha256": "c6fa30f2351a8c981be018c16941dac16c21bfdf86474dc586baaf166b3bc00c",
+            "url": "https://github.com/AdoptOpenJDK/openjdk12-binaries/releases/download/jdk-12.0.1%2B12/OpenJDK12U-jre_aarch64_linux_hotspot_12.0.1_12.tar.gz",
+            "version": "12.0.1"
+          },
+          "packageType": "jre",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "12",
+            "sha256": "85b3c4065b1540f1d0dbe533955a199e54a0cbe7bd6e1111e59d54e68b2f5b43",
+            "url": "https://github.com/AdoptOpenJDK/openjdk12-binaries/releases/download/jdk-12.0.1%2B12/OpenJDK12U-jre_x64_linux_hotspot_12.0.1_12.tar.gz",
+            "version": "12.0.1"
+          }
+        },
+        "openj9": {
+          "packageType": "jre",
+          "vmType": "openj9",
+          "x86_64": {
+            "build": "12",
+            "sha256": "24d6c5a6379cfb2bd93459aa51f3bc5507d992e147a4aae7e9d0159eb1d6849c",
+            "url": "https://github.com/AdoptOpenJDK/openjdk12-binaries/releases/download/jdk-12.0.1%2B12_openj9-0.14.1/OpenJDK12U-jre_x64_linux_openj9_12.0.1_12_openj9-0.14.1.tar.gz",
+            "version": "12.0.1"
+          }
+        }
+      }
+    },
+    "mac": {
+      "jdk": {
+        "hotspot": {
+          "packageType": "jdk",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "12",
+            "sha256": "dcb2ab681247298eda018df24166ba01674127083fb02892acf087e6181d8c56",
+            "url": "https://github.com/AdoptOpenJDK/openjdk12-binaries/releases/download/jdk-12.0.1%2B12/OpenJDK12U-jdk_x64_mac_hotspot_12.0.1_12.tar.gz",
+            "version": "12.0.1"
+          }
+        },
+        "openj9": {
+          "packageType": "jdk",
+          "vmType": "openj9",
+          "x86_64": {
+            "build": "12",
+            "sha256": "c66064d695ec56e9b7ac62c9b29c9b499d3b72eada18cab81b37e8f9bb15e87a",
+            "url": "https://github.com/AdoptOpenJDK/openjdk12-binaries/releases/download/jdk-12.0.1%2B12_openj9-0.14.1/OpenJDK12U-jdk_x64_mac_openj9_12.0.1_12_openj9-0.14.1.tar.gz",
+            "version": "12.0.1"
+          }
+        }
+      },
+      "jre": {
+        "hotspot": {
+          "packageType": "jre",
+          "vmType": "hotspot",
+          "x86_64": {
+            "build": "12",
+            "sha256": "a739b9b828ee1e83830739180af1c1f070431bba3812ab4f067dfca18e163b2a",
+            "url": "https://github.com/AdoptOpenJDK/openjdk12-binaries/releases/download/jdk-12.0.1%2B12/OpenJDK12U-jre_x64_mac_hotspot_12.0.1_12.tar.gz",
+            "version": "12.0.1"
+          }
+        },
+        "openj9": {
+          "packageType": "jre",
+          "vmType": "openj9",
+          "x86_64": {
+            "build": "12",
+            "sha256": "fd27dfa37a918a5cc5852c5304906fdcf856f070ec467c8bd99f68fe6fce20ec",
+            "url": "https://github.com/AdoptOpenJDK/openjdk12-binaries/releases/download/jdk-12.0.1%2B12_openj9-0.14.1/OpenJDK12U-jre_x64_mac_openj9_12.0.1_12_openj9-0.14.1.tar.gz",
+            "version": "12.0.1"
+          }
+        }
+      }
+    }
   }
 }
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31b32417e37e..efd722100152 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6860,6 +6860,25 @@ in
     then callPackage adoptopenjdk-bin-11-packages-linux.jre-openj9 {}
     else callPackage adoptopenjdk-bin-11-packages-darwin.jre-openj9 {};
 
+  adoptopenjdk-bin-12-packages-linux = import ../development/compilers/adoptopenjdk-bin/jdk12-linux.nix;
+  adoptopenjdk-bin-12-packages-darwin = import ../development/compilers/adoptopenjdk-bin/jdk12-darwin.nix;
+
+  adoptopenjdk-hotspot-bin-12 = if stdenv.isLinux
+    then callPackage adoptopenjdk-bin-12-packages-linux.jdk-hotspot {}
+    else callPackage adoptopenjdk-bin-12-packages-darwin.jdk-hotspot {};
+  adoptopenjdk-jre-hotspot-bin-12 = if stdenv.isLinux
+    then callPackage adoptopenjdk-bin-12-packages-linux.jre-hotspot {}
+    else callPackage adoptopenjdk-bin-12-packages-darwin.jre-hotspot {};
+
+  adoptopenjdk-openj9-bin-12 = if stdenv.isLinux
+    then callPackage adoptopenjdk-bin-12-packages-linux.jdk-openj9 {}
+    else callPackage adoptopenjdk-bin-12-packages-darwin.jdk-openj9 {};
+
+  adoptopenjdk-jre-openj9-bin-12 = if stdenv.isLinux
+    then callPackage adoptopenjdk-bin-12-packages-linux.jre-openj9 {}
+    else callPackage adoptopenjdk-bin-12-packages-darwin.jre-openj9 {};
+
+
   adoptopenjdk-bin = adoptopenjdk-hotspot-bin-11;
   adoptopenjdk-jre-bin = adoptopenjdk-jre-hotspot-bin-11;
 
