From: "Sam Griffin" <sam.griffin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adding tomcat version 8
Date: Thu, 21 Aug 2014 03:34:06 +0000
Message-ID: <3704.patch.219983d6ad1b@nixpkgs.nixlore.dev>
In-Reply-To: <3704@nixpkgs.nixlore.dev>
References: <3704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3704/commits/219983d6ad1bec55ab174d064d41d086654f9a17
X-GitHub-Login: sfultong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/tomcat/8.0.nix | 6 ++++++
 pkgs/top-level/all-packages.nix  | 2 ++
 2 files changed, 8 insertions(+)
 create mode 100644 pkgs/servers/http/tomcat/8.0.nix

diff --git a/pkgs/servers/http/tomcat/8.0.nix b/pkgs/servers/http/tomcat/8.0.nix
new file mode 100644
index 000000000000..63b8d2bbc94e
--- /dev/null
+++ b/pkgs/servers/http/tomcat/8.0.nix
@@ -0,0 +1,6 @@
+import ./recent.nix 
+  {
+    versionMajor = "8";
+    versionMinor = "0.9";
+    sha256 = "5ea3c8260088ee4fd223a532a4b0c23a10e549c34705e2f190279a1a7f1f83d9";
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7aeaf7f7a3c5..4ae428bd83ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7023,6 +7023,8 @@ let
   tomcat6 = callPackage ../servers/http/tomcat/6.0.nix { };
 
   tomcat7 = callPackage ../servers/http/tomcat/7.0.nix { };
+	
+  tomcat8 = callPackage ../servers/http/tomcat/8.0.nix { };
 
   tomcat_mysql_jdbc = callPackage ../servers/http/tomcat/jdbc/mysql { };
 
