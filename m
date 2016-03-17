From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcollectdclient: init at 5.5.0
Date: Thu, 17 Mar 2016 04:00:59 +0000
Message-ID: <13981.patch.6f4458d16f5a@nixpkgs.nixlore.dev>
In-Reply-To: <13981@nixpkgs.nixlore.dev>
References: <13981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13981/commits/6f4458d16f5ae7d89d163f37bf4f32e64bca0b36
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libcollectdclient/default.nix   | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/libraries/libcollectdclient/default.nix

diff --git a/pkgs/development/libraries/libcollectdclient/default.nix b/pkgs/development/libraries/libcollectdclient/default.nix
new file mode 100644
index 000000000000..f06fcec84126
--- /dev/null
+++ b/pkgs/development/libraries/libcollectdclient/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  version = "5.5.0";
+  name = "libcollectdclient-${version}";
+  tarname = "collectd-${version}";
+
+  src = fetchurl {
+    url = "http://collectd.org/files/${tarname}.tar.bz2";
+    sha256 = "847684cf5c10de1dc34145078af3fcf6e0d168ba98c14f1343b1062a4b569e88";
+  };
+
+  configureFlags = [
+    "--without-daemon"
+  ];
+
+  makeFlags = [
+    "-C src/libcollectdclient/"
+  ];
+
+  NIX_CFLAGS_COMPILE = "-Wno-error=cpp";
+
+  meta = with stdenv.lib; {
+    description = "C Library for collectd, a daemon which collects system performance statistics periodically";
+    homepage = http://collectd.org;
+    license = licenses.gpl2;
+    platforms = platforms.linux; # TODO: collectd may be linux but the C client may be more portable?
+    maintainers = [ maintainers.sheenobu maintainers.bjornfor ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6195748ef3d..4ee54fadd07f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7407,6 +7407,8 @@ let
 
   libcangjie = callPackage ../development/libraries/libcangjie { };
 
+  libcollectdclient = callPackage ../development/libraries/libcollectdclient { };
+
   libcredis = callPackage ../development/libraries/libcredis { };
 
   libctemplate = callPackage ../development/libraries/libctemplate { };
