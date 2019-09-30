From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vscode-extensions.python-language-server: init
Date: Mon, 30 Sep 2019 13:51:01 +0000
Message-ID: <70058.patch.459e81bc1f82@nixpkgs.nixlore.dev>
In-Reply-To: <70058@nixpkgs.nixlore.dev>
References: <70058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70058/commits/459e81bc1f82879b54e38ed3449ef192cd6da692
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aka make accessible to plugins like coc-python.
---
 pkgs/misc/vscode-extensions/default.nix       | 16 +++++++++++++
 .../misc/vscode-extensions/python/default.nix | 23 +------------------
 .../python/language-server.nix                | 19 +++++++++++++++
 3 files changed, 36 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/misc/vscode-extensions/python/language-server.nix

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index e1b928b13731..a8236b35c8b2 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -2,6 +2,19 @@
 
 let
   inherit (vscode-utils) buildVscodeMarketplaceExtension;
+
+  # The arch tag comes from 'PlatformName' defined here:
+  # https://github.com/Microsoft/vscode-python/blob/master/src/client/activation/types.ts
+  arch =
+    if stdenv.isLinux && stdenv.isx86_64 then "linux-x64"
+    else if stdenv.isDarwin then "osx-x64"
+    else throw "Only x86_64 Linux and Darwin are supported.";
+
+  python-language-server = callPackage ./python/language-server.nix {
+    extractNuGet = callPackage ./python/extract-nuget.nix {};
+    inherit arch;
+  };
+
 in
 #
 # Unless there is a good reason not to, we attempt to use the same name as the
@@ -63,9 +76,12 @@ in
   ms-vscode.cpptools = callPackage ./cpptools {};
 
   ms-python.python = callPackage ./python {
+    languageServer = python-language-server;
     extractNuGet = callPackage ./python/extract-nuget.nix { };
   };
 
+  inherit python-language-server;
+
   vscodevim.vim = buildVscodeMarketplaceExtension {
     mktplcRef = {
       name = "vim";
diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
index f4ebea8e4383..28a0ab63418d 100644
--- a/pkgs/misc/vscode-extensions/python/default.nix
+++ b/pkgs/misc/vscode-extensions/python/default.nix
@@ -6,6 +6,7 @@
 , ctagsUseFixed ? true, ctags     # When `true`, the ctags default setting will be fixed to specified.
                                   # Use version from `PATH` for default setting otherwise.
                                   # Defaults to `true` as usually not defined on a per projet basis.
+, languageServer
 }:
 
 assert pythonUseFixed -> null != python;
@@ -15,28 +16,6 @@ let
   pythonDefaultsTo = if pythonUseFixed then "${python}/bin/python" else "python";
   ctagsDefaultsTo = if ctagsUseFixed then "${ctags}/bin/ctags" else "ctags";
 
-  # The arch tag comes from 'PlatformName' defined here:
-  # https://github.com/Microsoft/vscode-python/blob/master/src/client/activation/types.ts
-  arch =
-    if stdenv.isLinux && stdenv.isx86_64 then "linux-x64"
-    else if stdenv.isDarwin then "osx-x64"
-    else throw "Only x86_64 Linux and Darwin are supported.";
-
-  languageServerSha256 = {
-    linux-x64 = "0j9251f8dfccmg0x9gzg1cai4k5zd0alcfpb0443gs4jqakl0lr2";
-    osx-x64 = "070qwwl08fa24rsnln4i5x9mfriqaw920l6v2j8d1r0zylxnyjsa";
-  }.${arch};
-
-  # version is languageServerVersion in the package.json
-  languageServer = extractNuGet rec {
-    name = "Python-Language-Server";
-    version = "0.3.40";
-
-    src = fetchurl {
-      url = "https://pvsc.azureedge.net/python-language-server-stable/${name}-${arch}.${version}.nupkg";
-      sha256 = languageServerSha256;
-    };
-  };
 in vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "python";
diff --git a/pkgs/misc/vscode-extensions/python/language-server.nix b/pkgs/misc/vscode-extensions/python/language-server.nix
new file mode 100644
index 000000000000..ef9df32f9f7b
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/python/language-server.nix
@@ -0,0 +1,19 @@
+{ fetchurl, extractNuGet, arch }:
+let
+
+  languageServerSha256 = {
+    linux-x64 = "1w3y0sn6ijk1vspi4lailg1q1iy9lwslhx92c7jbrrkiaszvaqwn";
+    osx-x64 = "11l4fic8cvgh1l3dq6qxi51pwhcic79zf13rhyajl5w5g13caafp";
+  }.${arch};
+in
+  # version is languageServerVersion in the package.json
+  extractNuGet rec {
+    name = "Python-Language-Server";
+    version = "0.4.24";
+
+    src = fetchurl {
+      url = "https://pvsc.azureedge.net/python-language-server-stable/${name}-${arch}.${version}.nupkg";
+      sha256 = languageServerSha256;
+    };
+  }
+
