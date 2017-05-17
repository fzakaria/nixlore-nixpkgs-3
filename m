From: "midchildan" <midchildan+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] pthread-stubs: init at 0.4
Date: Wed, 17 May 2017 10:11:39 +0000
Message-ID: <25852.patch.3b0d9b6868d5@nixpkgs.nixlore.dev>
In-Reply-To: <25852@nixpkgs.nixlore.dev>
References: <25852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25852/commits/3b0d9b6868d50da7d106dbf71d3491095125cb91
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/pthread-stubs/default.nix         | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix                 |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/libraries/pthread-stubs/default.nix

diff --git a/pkgs/development/libraries/pthread-stubs/default.nix b/pkgs/development/libraries/pthread-stubs/default.nix
new file mode 100644
index 000000000000..6891c7f04694
--- /dev/null
+++ b/pkgs/development/libraries/pthread-stubs/default.nix
@@ -0,0 +1,17 @@
+{stdenv, fetchurl}:
+
+stdenv.mkDerivation rec {
+  name = "pthread-stubs-${version}";
+  version = "0.4";
+
+  src = fetchurl {
+    url = "https://xcb.freedesktop.org/dist/libpthread-stubs-${version}.tar.gz";
+    sha256 = "1ng9f30hqhn6fmp6n56lrymk81m4wlpv1mybifhcx701g5mnimah";
+  };
+
+  meta = with stdenv.lib; {
+    description = "pthread stubs not provided by native libc";
+    homepage = "https://xcb.freedesktop.org";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fac1be85085..0da992801798 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3679,6 +3679,8 @@ with pkgs;
 
   psutils = callPackage ../tools/typesetting/psutils { };
 
+  pthread_stubs = callPackage ../development/libraries/pthread-stubs { };
+
   pv = callPackage ../tools/misc/pv { };
 
   pwgen = callPackage ../tools/security/pwgen { };
