From: "Marcell Vazquez-Chanlatte" <mvc@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] adding rawdog rss reader
Date: Wed, 24 Dec 2014 03:32:42 +0000
Message-ID: <5460.patch.7613a7e03fcc@nixpkgs.nixlore.dev>
In-Reply-To: <5460@nixpkgs.nixlore.dev>
References: <5460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5460/commits/7613a7e03fccc8aa8679ce762775bbfe4a1b1b6e
X-GitHub-Login: mvcisback
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/feedreaders/rawdog/default.nix    | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix                  |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/applications/networking/feedreaders/rawdog/default.nix

diff --git a/pkgs/applications/networking/feedreaders/rawdog/default.nix b/pkgs/applications/networking/feedreaders/rawdog/default.nix
new file mode 100644
index 000000000000..a59ca9e121f2
--- /dev/null
+++ b/pkgs/applications/networking/feedreaders/rawdog/default.nix
@@ -0,0 +1,16 @@
+{ stdenv, fetchurl, pythonPackages }:
+
+pythonPackages.buildPythonPackage rec {
+  name = "rawdog";
+  src = fetchurl {
+    url = "http://offog.org/files/rawdog-2.20.tar.gz";
+    sha256 = "0a63b26cc111b0deca441f498177b49be0330760c5c0e24584cdb9ba1e7fd5a6";
+  };
+
+   propagatedBuildInputs = with pythonPackages; [ feedparser ];
+  
+  meta = {
+    homepage = "http://offog.org/code/rawdog/";
+    description = "rawdog is an RSS Aggregator Without Delusions Of Grandeur.";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 663fa14d076a..593a47ed3f29 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2248,6 +2248,8 @@ let
 
   ranger = callPackage ../applications/misc/ranger { };
 
+  rawdog = callPackage ../applications/networking/feedreaders/rawdog { };
+
   privateer = callPackage ../games/privateer { };
 
   redmine = callPackage ../applications/version-management/redmine { };
