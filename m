From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] elastic-apm-server: init at 6.5.1
Date: Wed, 20 Mar 2019 23:12:31 +0000
Message-ID: <57995.patch.d798941403c4@nixpkgs.nixlore.dev>
In-Reply-To: <57995@nixpkgs.nixlore.dev>
References: <57995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57995/commits/d798941403c474d900ec04396f31630d5b5a1163
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/elastic-apm-server/default.nix       | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/servers/misc/elastic-apm-server/default.nix

diff --git a/pkgs/servers/misc/elastic-apm-server/default.nix b/pkgs/servers/misc/elastic-apm-server/default.nix
new file mode 100644
index 000000000000..c6c2a18698d5
--- /dev/null
+++ b/pkgs/servers/misc/elastic-apm-server/default.nix
@@ -0,0 +1,62 @@
+{ elk6Version
+, enableUnfree ? true
+, stdenv
+, fetchurl
+, makeWrapper
+, autoPatchelfHook
+}:
+
+with stdenv.lib;
+let
+
+  inherit (builtins) elemAt;
+  info = splitString "-" stdenv.hostPlatform.system;
+  arch = elemAt info 0;
+  plat = elemAt info 1;
+  shas =
+    if enableUnfree
+    then {
+      "x86-linux" = "0xa7jfsmg6mzw881k7j8rkph586dpcl7afycdds70n43ixrqsp07";
+      "x86_64-linux" = "0cw0xqx4zyanhbh6irpkn9anw00navwqnfhzpwxpmkmn7w4lj64b";
+      "x86_64-darwin" = "0b15m4j11qirbkq30i7m5xd51jz39ym8qiah18276vc6i7h13zbf";
+    }
+    else {
+      "x86-linux" = "0iq34g4ypbdbwbaiyaicj0zj9c0xdryd6b3y0dxcdbhywjn32a5v";
+      "x86_64-linux" = "09nb2n4mn1bp4iprgrks3d2chxsd7a5wzys969vfxxc54y9bhy8x";
+      "x86_64-darwin" = "1nr75mygiza6l5v3daqsf2cpb47hkjpv0mnajlhacpf24cvvxlkb";
+    };
+
+in stdenv.mkDerivation (rec {
+  name = "apm-server-${optionalString (!enableUnfree) "oss-"}${version}";
+  version = elk6Version;
+
+  src = fetchurl {
+    url = "https://artifacts.elastic.co/downloads/apm-server/${name}-${plat}-${arch}.tar.gz";
+    sha256 = shas."${stdenv.hostPlatform.system}" or (throw "Unknown architecture");
+  };
+
+  buildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/{bin,share}
+    cp apm-server $out/bin
+    cp -r apm-server.yml fields.yml kibana $out/share
+  '';
+
+  passthru = { inherit enableUnfree; };
+
+  meta = {
+    description = "Open Source Application Performance Monitoring";
+    license = if enableUnfree then licenses.elastic else licenses.asl20;
+    platforms = platforms.unix;
+  };
+} // optionalAttrs enableUnfree {
+  dontPatchELF = true;
+  nativeBuildInputs = [ autoPatchelfHook ];
+  postFixup = ''
+    for exe in $(find $out/bin -executable -type f); do
+      echo "patching $exe..."
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$exe"
+    done
+  '';
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90daabcf890f..71a88ec9269f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2534,6 +2534,11 @@ in
     callPackage ../servers/search/elasticsearch/plugins.nix { }
   );
 
+  elastic-apm-server = callPackage ../servers/misc/elastic-apm-server { };
+  elastic-apm-server-oss = callPackage ../servers/misc/elastic-apm-server {
+    enableUnfree = false;
+  };
+
   embree2 = callPackage ../development/libraries/embree/2.x.nix { };
 
   emem = callPackage ../applications/misc/emem { };
