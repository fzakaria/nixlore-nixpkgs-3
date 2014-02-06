From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add newrelic-sysmond version 1.3.1.437
Date: Thu, 06 Feb 2014 02:19:03 +0000
Message-ID: <1687.patch.29fc30a3f63e@nixpkgs.nixlore.dev>
In-Reply-To: <1687@nixpkgs.nixlore.dev>
References: <1687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1687/commits/29fc30a3f63e2255899ba73a0be247fcf845292d
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../tools/system/newrelic-sysmond/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/system/newrelic-sysmond/default.nix

diff --git a/pkgs/tools/system/newrelic-sysmond/default.nix b/pkgs/tools/system/newrelic-sysmond/default.nix
new file mode 100644
index 000000000000..af68eaf529c1
--- /dev/null
+++ b/pkgs/tools/system/newrelic-sysmond/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "newrelic-sysmond-1.3.1.437";
+  meta = {
+    description = "New Relic system monitor daemon";
+    homepage    = "https://newrelic.com";
+    license     = "unfree-redistributable";
+  };
+  src = fetchurl {
+    url    = "http://download.newrelic.com/server_monitor/release/${name}-linux.tar.gz";
+    sha256 = "efe04ef6f1b23d327fe7bb56f4d181d6c42fec9d9cb8238d220defc5ef08b20f";
+  };
+
+  arch = if stdenv.system == "x86_64-linux" then "x64"
+    else if stdenv.system == "i686-linux" then "x86"
+    else throw "nrsysmond: ${stdenv.system} not supported!";
+  daemonexe = "${name}-linux/daemon/nrsysmond." + arch;
+
+  libPath = stdenv.lib.makeLibraryPath [ stdenv.gcc.libc ];
+
+  unpackPhase = ''tar zxf $src'';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ${daemonexe} $out/bin/nrsysmond
+  '';
+
+  fixupPhase = ''
+    patchelf --interpreter "$(cat $NIX_GCC/nix-support/dynamic-linker)" \
+      --set-rpath $libPath $out/bin/nrsysmond
+  '';
+
+  phases = "unpackPhase installPhase fixupPhase";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bbc14656e8eb..2f49085c84a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -588,6 +588,8 @@ let
 
   rsyslog = callPackage ../tools/system/rsyslog { };
 
+  newrelic_sysmond = callPackage ../tools/system/newrelic-sysmond { };
+
   mcrypt = callPackage ../tools/misc/mcrypt { };
 
   mcelog = callPackage ../os-specific/linux/mcelog { };
