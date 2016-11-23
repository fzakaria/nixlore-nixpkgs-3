From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skopeo: init at 0.1.16
Date: Wed, 23 Nov 2016 22:52:02 +0000
Message-ID: <20667.patch.257b0923f2dd@nixpkgs.nixlore.dev>
In-Reply-To: <20667@nixpkgs.nixlore.dev>
References: <20667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20667/commits/257b0923f2dd34489f282f0342739461e608f2a1
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/development/tools/skopeo/default.nix | 26 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/tools/skopeo/default.nix

diff --git a/pkgs/development/tools/skopeo/default.nix b/pkgs/development/tools/skopeo/default.nix
new file mode 100644
index 000000000000..ba303fd20763
--- /dev/null
+++ b/pkgs/development/tools/skopeo/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, lib, buildGoPackage, fetchFromGitHub, gpgme }:
+
+buildGoPackage rec {
+  name = "skopeo-${version}";
+  version = "0.1.16";
+  rev = "v${version}";
+
+  goPackagePath = "github.com/projectatomic/skopeo";
+  excludedPackages = "integration";
+
+  buildInputs = [ gpgme ];
+  
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "projectatomic";
+    repo = "skopeo";
+    sha256 = "11na7imx6yc1zijb010hx6fjh6v0m3wm5r4sa2nkclm5lkjq259b";
+  };
+
+  meta = {
+    description = "A command line utility for various operations on container images and image repositories.";
+    homepage = "https://github.com/projectatomic/skopeo";
+    maintainers = with stdenv.lib.maintainers; [ vdemeester ];
+    license = stdenv.lib.licenses.asl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 551b8eaba85c..5d451d4afc4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11440,6 +11440,8 @@ in
     rcshutdown = "/etc/rc.d/rc.shutdown";
   };
 
+  skopeo = callPackage ../development/tools/skopeo { };
+
   smem = callPackage ../os-specific/linux/smem { };
 
   statifier = callPackage ../os-specific/linux/statifier { };
