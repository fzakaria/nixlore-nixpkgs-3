From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nginxModules.quiche: init
Date: Wed, 05 Feb 2020 18:05:28 +0000
Message-ID: <79287.patch.5497e24a4217@nixpkgs.nixlore.dev>
In-Reply-To: <79287@nixpkgs.nixlore.dev>
References: <79287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79287/commits/5497e24a421714cb947a2ae9d1cac1d52dead27b
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 9fcb3305f0ac..f5ea79600f6c 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -279,6 +279,33 @@ in
     };
   };
 
+  quiche = rec {
+    src = pkgs.quiche.src;
+    patches = [
+      "${src}/extras/nginx/nginx-1.16.patch"
+    ];
+    inputs = with pkgs; [
+      cmake
+      perl
+      go
+    ];
+    preConfigure = ''
+      export HOME=/tmp
+      cp -R ${src} /build/quiche
+      chmod -R +w /build/quiche
+      mkdir -p /build/quiche/target/release/
+      cp ${pkgs.quiche}/lib/libquiche.a /build/quiche/target/release/
+      # turn cargo build into noop
+      substituteInPlace auto/lib/quiche/make --replace "cargo" "echo"
+    '';
+    configureFlags = [
+      "--build=quiche-${pkgs.quiche.version}"
+      "--with-http_v3_module"
+      "--with-openssl=/build/quiche/deps/boringssl"
+      "--with-quiche=/build/quiche"
+    ];
+  };
+
   rtmp ={
     src = fetchFromGitHub {
       owner = "arut";
