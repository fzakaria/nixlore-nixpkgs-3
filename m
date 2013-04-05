From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/25] Add reaper
Date: Fri, 05 Apr 2013 18:24:47 +0000
Message-ID: <450.patch.15f73ec8aa1b@nixpkgs.nixlore.dev>
In-Reply-To: <450@nixpkgs.nixlore.dev>
References: <450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450/commits/15f73ec8aa1b74bbbaaa72b7d12eaca7171f9d8c
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/reaper/default.nix | 49 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  4 ++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/applications/misc/reaper/default.nix

diff --git a/pkgs/applications/misc/reaper/default.nix b/pkgs/applications/misc/reaper/default.nix
new file mode 100644
index 000000000000..339dbeb33336
--- /dev/null
+++ b/pkgs/applications/misc/reaper/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, fetchurl, makeWrapper, cmake, unzip, curl, amdappsdk }:
+
+stdenv.mkDerivation rec {
+  version = "v13beta4";
+  name = "reaper-${version}";
+
+  src = fetchurl {
+    url = "http://zerosignalgame.com/reaper${version}_src.zip";
+    sha256  = "1l42n3y9wb4manay35k7p3fn3ybiid3dhf0q2wdq7fxp63498ypk";
+  };
+
+  buildInputs = [ stdenv makeWrapper cmake unzip curl amdappsdk ];
+  #configureScript = "./autogen.sh";
+  #configureFlags = "--enable-scrypt";
+  NIX_LDFLAGS = "-lgcc_s";
+
+  sourceRoot = ".";
+
+  #preConfigure = ''
+  #  ln -s ${amdadlsdk}/include/* ADL_SDK/
+  #'';
+
+  #postBuild = ''
+  #  gcc api-example.c -I compat/jansson -o cgminer-api
+  #'';
+
+  #postInstall = ''
+  #  cp cgminer-api $out/bin/
+  #  chmod 444 $out/bin/*.cl
+  #'';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp reaper $out/bin
+    wrapProgram "$out/bin/reaper" --prefix PATH ":" "${stdenv.gcc}/bin"
+  '';
+
+  meta = {
+    description = "CPU/GPU miner in c for bitcoin";
+    longDescription= ''
+      This is a multi-threaded multi-pool GPU, FPGA and ASIC miner with ATI GPU
+      monitoring, (over)clocking and fanspeed support for bitcoin and derivative
+      coins. Do not use on multiple block chains at the same time!
+    '';
+    homepage = "https://github.com/ckolivas/cgminer";
+    license = stdenv.lib.licenses.gpl3;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3ea6f48fbf9..30ae8c493e7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6631,6 +6631,10 @@ let
     amdappsdk = amdappsdk28;
   };
 
+  reaper = callPackage ../applications/misc/reaper {
+    amdappsdk = amdappsdk26;
+  };
+
   bitlbee = callPackage ../applications/networking/instant-messengers/bitlbee {
     # For some reason, TLS support is broken when using GnuTLS 3.0 (can't
     # connect to jabber.org, for instance.)
