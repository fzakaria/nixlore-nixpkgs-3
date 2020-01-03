From: "timor" <timor.dd@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opensnitch: init at 1.0.0.b-2019-10-09
Date: Fri, 03 Jan 2020 19:47:07 +0000
Message-ID: <76897.patch.d60424ae6a85@nixpkgs.nixlore.dev>
In-Reply-To: <76897@nixpkgs.nixlore.dev>
References: <76897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76897/commits/d60424ae6a85ab76155ba61b5f95f5a6a3d1c2fc
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/opensnitch/default.nix | 57 +++++++++++++++
 pkgs/tools/security/opensnitch/deps.nix    | 84 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  3 +
 3 files changed, 144 insertions(+)
 create mode 100644 pkgs/tools/security/opensnitch/default.nix
 create mode 100644 pkgs/tools/security/opensnitch/deps.nix

diff --git a/pkgs/tools/security/opensnitch/default.nix b/pkgs/tools/security/opensnitch/default.nix
new file mode 100644
index 000000000000..e6a3d0440184
--- /dev/null
+++ b/pkgs/tools/security/opensnitch/default.nix
@@ -0,0 +1,57 @@
+{ lib, stdenv, pkgs, python3Packages, fetchFromGitHub, libnetfilter_queue
+, libnfnetlink, libpcap, protobuf, buildGoPackage, pkg-config
+, qt5
+}:
+
+let
+  version = "1.0.0.b-2019-10-09";
+  src = fetchFromGitHub {
+    owner = "evilsocket";
+    repo = "opensnitch";
+    rev = "2b49871a2d1b8346eba169343b29d099a9e5c355";
+    sha256 = "00zgy40crlcx2h42wibg5m6pxjyfaxpkhxyq523i70q7dh4aj2jm";
+  };
+  meta = {
+    description = "GNU/Linux port of the Little Snitch application firewall";
+    license = lib.licenses.gpl3;
+    homepage = "https://github.com/evilsocket/opensnitch";
+    platforms = lib.platforms.unix;
+  };
+in
+
+{
+  opensnitchd = buildGoPackage rec {
+    pname = "opensnitch-daemon";
+    inherit src version meta;
+    goPackagePath = "github.com/evilsocket/opensnitch";
+    subPackages = [ "./daemon" ];
+    goDeps = ./deps.nix;
+    buildInputs = [ pkg-config libnetfilter_queue libnfnetlink libpcap protobuf ];
+    postInstall = "mv $bin/bin/daemon $bin/bin/opensnitchd";
+  };
+
+  opensnitch-ui = python3Packages.buildPythonApplication rec {
+    pname = "opensnitch-ui";
+    inherit src version meta;
+    sourceRoot = "source/ui";
+    dontWrapPythonPrograms = true;
+    nativeBuildInputs = [ qt5.wrapQtAppsHook stdenv python3Packages.pyqt5 ];
+    preBuild = ''
+      pyrcc5 -o opensnitch/resources_rc.py opensnitch/res/resources.qrc
+    '';
+    propagatedBuildInputs = with python3Packages; [
+      grpcio
+      grpcio-tools
+      pyinotify
+      configparser
+      pyqt5
+      unicode-slugify
+    ] ;
+    doCheck = false;
+    postInstall = ''
+      for program in $out/bin/*; do
+      wrapQtApp $program --prefix PYTHONPATH : $PYTHONPATH
+      done
+    '';
+  };
+}
diff --git a/pkgs/tools/security/opensnitch/deps.nix b/pkgs/tools/security/opensnitch/deps.nix
new file mode 100644
index 000000000000..5bc87f73130b
--- /dev/null
+++ b/pkgs/tools/security/opensnitch/deps.nix
@@ -0,0 +1,84 @@
+# file generated from Gopkg.lock using dep2nix (https://github.com/nixcloud/dep2nix)
+[
+  {
+    goPackagePath  = "github.com/evilsocket/ftrace";
+    fetch = {
+      type = "git";
+      url = "https://github.com/evilsocket/ftrace";
+      rev =  "06529699d3b47fd1adae671b6851dd6f7539c841";
+      sha256 = "16njp0j1g8mcw5abw1zwsa7zqfvb01lm2sl0180dy5r37vcp3h54";
+    };
+  }
+  {
+    goPackagePath  = "github.com/fsnotify/fsnotify";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fsnotify/fsnotify";
+      rev =  "c2828203cd70a50dcccfb2761f8b1f8ceef9a8e9";
+      sha256 = "07va9crci0ijlivbb7q57d2rz9h27zgn2fsm60spjsqpdbvyrx4g";
+    };
+  }
+  {
+    goPackagePath  = "github.com/golang/protobuf";
+    fetch = {
+      type = "git";
+      url = "https://github.com/golang/protobuf";
+      rev =  "925541529c1fa6821df4e44ce2723319eb2be768";
+      sha256 = "1d3zjvhl115l23xakj0014qpjchivlg098h10v5nfirkk1i9f9sa";
+    };
+  }
+  {
+    goPackagePath  = "github.com/google/gopacket";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/gopacket";
+      rev =  "11c65f1ca9081dfea43b4f9643f5c155583b73ba";
+      sha256 = "07bagq7bf2lx8hmy4wg0j258y67c2ydm0h2d0z70c150557mklvx";
+    };
+  }
+  {
+    goPackagePath  = "golang.org/x/net";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/net";
+      rev =  "8d16fa6dc9a85c1cd3ed24ad08ff21cf94f10888";
+      sha256 = "1bb4vkcdspxby2vg72rbpafji3wnpp28i3gwkhivh5xk4kvi9crl";
+    };
+  }
+  {
+    goPackagePath  = "golang.org/x/sys";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sys";
+      rev =  "b126b21c05a91c856b027c16779c12e3bf236954";
+      sha256 = "01i6izkswkm79ydlkz8nkwvp7f57xf53ffh6pzka16qng4ljy1v9";
+    };
+  }
+  {
+    goPackagePath  = "golang.org/x/text";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/text";
+      rev =  "f21a4dfb5e38f5895301dc265a8def02365cc3d0";
+      sha256 = "0r6x6zjzhr8ksqlpiwm5gdd7s209kwk5p4lw54xjvz10cs3qlq19";
+    };
+  }
+  {
+    goPackagePath  = "google.golang.org/genproto";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/go-genproto";
+      rev =  "7fd901a49ba6a7f87732eb344f6e3c5b19d1b200";
+      sha256 = "1j5y7md243f8x37fnwwlgpvrpnyliqh2b07hs26dy7655ifay486";
+    };
+  }
+  {
+    goPackagePath  = "google.golang.org/grpc";
+    fetch = {
+      type = "git";
+      url = "https://github.com/grpc/grpc-go";
+      rev =  "d11072e7ca9811b1100b80ca0269ac831f06d024";
+      sha256 = "1b8kjz9cqlf74mp51vdvsh5yg0vpgsc7pd7mq61mn2m3xwcgwzzl";
+    };
+  }
+]
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3159ce10388..9d7a11a42df8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20314,6 +20314,9 @@ in
     buildGoPackage = buildGo112Package;
   };
 
+  inherit (callPackage ../tools/security/opensnitch { })
+  opensnitchd opensnitch-ui;
+
   oroborus = callPackage ../applications/window-managers/oroborus {};
 
   osm2pgsql = callPackage ../tools/misc/osm2pgsql { };
