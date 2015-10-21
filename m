From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] activemq: Add 5.12.1 version
Date: Wed, 21 Oct 2015 11:33:59 +0000
Message-ID: <10509.patch.9c668d847fdb@nixpkgs.nixlore.dev>
In-Reply-To: <10509@nixpkgs.nixlore.dev>
References: <10509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10509/commits/9c668d847fdbd97100718fa86c3161570e89f6f4
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/apache-activemq/5.12.nix | 6 ++++++
 pkgs/top-level/all-packages.nix                     | 2 ++
 2 files changed, 8 insertions(+)
 create mode 100644 pkgs/development/libraries/apache-activemq/5.12.nix

diff --git a/pkgs/development/libraries/apache-activemq/5.12.nix b/pkgs/development/libraries/apache-activemq/5.12.nix
new file mode 100644
index 000000000000..e2e3af96532a
--- /dev/null
+++ b/pkgs/development/libraries/apache-activemq/5.12.nix
@@ -0,0 +1,6 @@
+import ./recent.nix
+  rec {
+    version = "5.12.1";
+    sha256 = "1hn6pls12dzc2fngz6lji7kmz7blvd3z1dq4via8gd4fjflmw5c9";
+    mkUrl = name: "mirror://apache/activemq/${version}/${name}-bin.tar.gz";
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f10895d9d9b..ce8ddb862e5c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5983,6 +5983,8 @@ let
 
   activemq = callPackage ../development/libraries/apache-activemq/5.8.nix { };
 
+  activemq512 = callPackage ../development/libraries/apache-activemq/5.12.nix { };
+
   adns = callPackage ../development/libraries/adns { };
 
   afflib = callPackage ../development/libraries/afflib { };
