From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] i8kutils: Init
Date: Sat, 08 Sep 2018 20:16:00 +0000
Message-ID: <46390.patch.7b37f65f3e2c@nixpkgs.nixlore.dev>
In-Reply-To: <46390@nixpkgs.nixlore.dev>
References: <46390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46390/commits/7b37f65f3e2cfc9423347356e309f1e90de6300f
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The utils for talking to the i8k kernel module. The kernel module
controls the fans in Dell laptops.
---
 pkgs/tools/system/i8kutils/default.nix | 45 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/system/i8kutils/default.nix

diff --git a/pkgs/tools/system/i8kutils/default.nix b/pkgs/tools/system/i8kutils/default.nix
new file mode 100644
index 000000000000..68f980a21eb3
--- /dev/null
+++ b/pkgs/tools/system/i8kutils/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, fetchFromGitHub, tcl, bash, acpi, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  name = "i8kutils-${version}";
+  version = "2018-06-03";
+
+  src = fetchFromGitHub {
+    owner = "vitorafsr";
+    repo = "i8kutils";
+    rev = "ade7dc70fe00b6067916a0f235ec2b5cffb41dec";
+    sha256 = "1qa7ga8apavqsyxas8rh11d3bbkavlxxr90hl95h0k5sg9v583na";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postPatch = ''
+    substituteInPlace i8kmon \
+      --replace '/usr/bin/env tclsh' ${tcl}/bin/tclsh \
+      --replace /usr/bin/i8kfan $out/bin/i8kfan \
+      --replace i8kctl $out/bin/i8kctl
+    substituteInPlace i8kfan \
+      --replace /bin/bash ${bash}/bin/bash \
+      --replace /usr/bin/i8kctl $out/bin/i8kctl
+  '';
+
+  installPhase = ''
+    mkdir -p $out/{bin,etc/modprobe.d,share/man1}
+   
+    cp i8kmon i8kfan i8kctl $out/bin/
+    cp dell-smm-hwmon.conf $out/etc/modprobe.d
+    cp i8kmon.1 $out/share/man1/
+  '';
+
+  preFixup = ''
+    wrapProgram "$out/bin/i8kmon" \
+      --prefix PATH : "${acpi}/bin/"
+  '';
+
+  meta = {
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ bkchr ];
+    platforms = stdenv.lib.platforms.linux;
+    description = "User-space programs for controlling the fans on some Dell laptops.";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7fea38867013..d3d09c129080 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22205,6 +22205,8 @@ with pkgs;
 
   thinkfan = callPackage ../tools/system/thinkfan { };
 
+  i8kutils = callPackage ../tools/system/i8kutils { };
+
   dell-bios-fan-control = callPackage ../tools/system/dell-bios-fan-control { };
 
   tup = callPackage ../development/tools/build-managers/tup { };
