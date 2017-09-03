From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docker-lvm-plugin: init at 1.0.0
Date: Sun, 03 Sep 2017 13:35:49 +0000
Message-ID: <28935.patch.e3add6633da4@nixpkgs.nixlore.dev>
In-Reply-To: <28935@nixpkgs.nixlore.dev>
References: <28935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28935/commits/e3add6633da460af8bdf759533e5d93dd31ff9fe
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/docker/lvm.nix             | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/virtualization/docker/lvm.nix

diff --git a/pkgs/applications/virtualization/docker/lvm.nix b/pkgs/applications/virtualization/docker/lvm.nix
new file mode 100644
index 000000000000..29678e629a1f
--- /dev/null
+++ b/pkgs/applications/virtualization/docker/lvm.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildGoPackage, fetchFromGitHub }:
+
+buildGoPackage rec {
+  name = "docker-lvm-plugin-${version}";
+  version = "1.0.0";
+
+  goPackagePath = "github.com/projectatomic/docker-lvm-plugin";
+
+  src = fetchFromGitHub {
+    owner = "projectatomic";
+    repo = "docker-lvm-plugin";
+    rev = "8647404eed561d32835d6bc032b1c330ee31ed5b";
+    sha256 = "0z9anmx35s59gqdsbxg0wn3kafk7yiazq8xb7faj993g1y3wd71n";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Docker volume plugin for LVM volumes";
+    license = licenses.lgpl3;
+    maintainers = [ maintainers.offline ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2993b0647e4..1fc7f20cdf10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13846,6 +13846,7 @@ with pkgs;
   docker-edge = docker_17_07;
 
   docker-proxy = callPackage ../applications/virtualization/docker/proxy.nix { };
+  docker-lvm-plugin = callPackage ../applications/virtualization/docker/lvm.nix {};
 
   docker-gc = callPackage ../applications/virtualization/docker/gc.nix { };
 
