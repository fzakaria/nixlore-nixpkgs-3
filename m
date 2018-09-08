From: "Scott W. Dunlop" <swdunlop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mage: init at 1.2.4
Date: Sat, 08 Sep 2018 23:54:09 +0000
Message-ID: <46407.patch.c156eb4c3e2b@nixpkgs.nixlore.dev>
In-Reply-To: <46407@nixpkgs.nixlore.dev>
References: <46407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46407/commits/c156eb4c3e2b68a35dc4685845ecc3e8a53e8920
X-GitHub-Login: swdunlop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/mage/default.nix     | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/mage/default.nix

diff --git a/pkgs/development/tools/build-managers/mage/default.nix b/pkgs/development/tools/build-managers/mage/default.nix
new file mode 100644
index 000000000000..830cc2c8ddb0
--- /dev/null
+++ b/pkgs/development/tools/build-managers/mage/default.nix
@@ -0,0 +1,31 @@
+{  buildGoPackage, fetchFromGitHub, lib  }:
+
+with lib;
+
+buildGoPackage rec {
+  name = "mage-${version}";
+  version = "1.2.4";
+  rev = "v${version}";
+
+  goPackagePath = "github.com/magefile/mage";
+  subPackages = [ "." ];
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "magefile";
+    repo = "mage";
+    sha256 = "1870pgxsbhj54z8ks26pzidzsr2mfl1g226gw9j6s3xjdbbslylk";
+  };
+  
+  # ex: from pkgs/development/tools/dep/default.nix
+  # buildFlagsArray = ("-ldflags=-s -w -X main.commitHash=${rev} -X main.version=${version}");
+  buildFlagsArray = ("-ldflags=-X github.com/magefile/mage/mage.gitTag=${rev}");
+
+  meta = {
+    description = "A Make/Rake-like Build Tool Using Go";
+    license = licenses.asl20;
+    maintainers = [ maintainers.swdunlop ];
+    homepage = https://magefile.org/;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b107fa5929a9..db56fe34ef45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8470,6 +8470,8 @@ with pkgs;
 
   go-md2man = callPackage ../development/tools/misc/md2man {};
 
+  mage = callPackage ../development/tools/build-managers/mage { };
+
   minify = callPackage ../development/web/minify { };
 
   minizinc = callPackage ../development/tools/minizinc { };
