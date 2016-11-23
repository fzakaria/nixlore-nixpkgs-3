From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delve: init at 0.11.0-alpha
Date: Wed, 23 Nov 2016 22:32:20 +0000
Message-ID: <20665.patch.b808dabea049@nixpkgs.nixlore.dev>
In-Reply-To: <20665@nixpkgs.nixlore.dev>
References: <20665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20665/commits/b808dabea049ee1559fef4b37b182ee58d85cc6d
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/development/tools/delve/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/tools/delve/default.nix

diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
new file mode 100644
index 000000000000..0276b3f96013
--- /dev/null
+++ b/pkgs/development/tools/delve/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
+
+buildGoPackage rec {
+  name = "delve-${version}";
+  version = "0.11.0-alpha";
+
+  goPackagePath = "github.com/derekparker/delve";
+  excludedPackages = "_fixtures";
+
+  src = fetchFromGitHub {
+    owner = "derekparker";
+    repo = "delve";
+    rev = "v${version}";
+    sha256 = "10axxlvqpa6gx6pz2djp8bb08b83rdj1pavay0nqdd2crsb6rvgd";
+  };
+
+  meta = {
+    description = "debugger for the Go programming language";
+    homepage = "https://github.com/derekparker/delve";
+    maintainers = with stdenv.lib.maintainers; [ vdemeester ];
+    license = stdenv.lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 551b8eaba85c..bf2621c66e40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11304,6 +11304,8 @@ in
     inherit (gnome2) gtk gtkmm;
   };
 
+  delve = callPackage ../development/tools/delve { };
+
   go-bindata = callPackage ../development/tools/go-bindata { };
 
   go-bindata-assetfs = callPackage ../development/tools/go-bindata-assetfs { };
