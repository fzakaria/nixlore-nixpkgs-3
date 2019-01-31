From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dotnet-sdk: bumped to v2.1.503 dotnet: added runtime at v2.1.7
Date: Thu, 31 Jan 2019 20:21:26 +0000
Message-ID: <55013.patch.c668ae96d704@nixpkgs.nixlore.dev>
In-Reply-To: <55013@nixpkgs.nixlore.dev>
References: <55013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55013/commits/c668ae96d7048b444f2987373ab958934f9e4d79
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the dotnet runtime is a cutdown version of the sdk thus if the sdk is
installed then runtime does not need to be installed.
---
 .../compilers/dotnet/runtime/default.nix      | 60 +++++++++++++++++++
 .../compilers/dotnet/sdk/default.nix          | 12 ++--
 2 files changed, 67 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/compilers/dotnet/runtime/default.nix

diff --git a/pkgs/development/compilers/dotnet/runtime/default.nix b/pkgs/development/compilers/dotnet/runtime/default.nix
new file mode 100644
index 000000000000..19cbd2d9abb7
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/runtime/default.nix
@@ -0,0 +1,60 @@
+{ stdenv
+, fetchurl
+, libunwind
+, openssl
+, icu
+, libuuid
+, zlib
+, curl
+}:
+
+let
+  rpath = stdenv.lib.makeLibraryPath [ stdenv.cc.cc libunwind libuuid icu openssl zlib curl ];
+in
+  stdenv.mkDerivation rec {
+    version = "2.1.7";
+    name = "dotnet-${version}";
+
+    src = fetchurl {
+      url = "https://download.visualstudio.microsoft.com/download/pr/085b427b-66f6-4cf5-bee3-5f4cbef2b72c/9c1ad276cf957258d123a3b268ec9304/aspnetcore-runtime-2.1.7-linux-x64.tar.gz";
+      # use sha512 from the download page
+      sha512 = "2nkihh8n2ncsjlkj89vkxi8k5v4z9nhw4600s2c701azcvxaq85mizb7q0bqd6rcj0270drw7jqbrlkxiy3yvqrkdwin0cnwbwprvzy";
+    };
+
+    unpackPhase = ''
+      mkdir src
+      cd src
+      tar xvzf $src
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./dotnet
+      patchelf --set-rpath "${rpath}" ./dotnet
+      find -type f -name "*.so" -exec patchelf --set-rpath "${rpath}" {} \;
+      echo -n "dotnet version: "
+      ./dotnet --info
+      runHook postBuild
+    '';
+
+    dontPatchELF = true;
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/bin
+      cp -r ./ $out
+      ln -s $out/dotnet $out/bin/dotnet
+      runHook postInstall
+    '';
+
+    meta = with stdenv.lib; {
+      homepage = https://dotnet.github.io/;
+      description = ".NET Core Runtime ${version}";
+      # if dotnet sdk is installed then use it instead of the runtime pkg
+      # refer to sdk/default.nix
+      priority = 0;
+      platforms = [ "x86_64-linux" ];
+      maintainers = with maintainers; [ ghuntley kuznero ];
+      license = licenses.mit;
+    };
+  }
diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
index 4e8ab34b1011..a0d41d0c1d96 100644
--- a/pkgs/development/compilers/dotnet/sdk/default.nix
+++ b/pkgs/development/compilers/dotnet/sdk/default.nix
@@ -12,14 +12,13 @@ let
   rpath = stdenv.lib.makeLibraryPath [ stdenv.cc.cc libunwind libuuid icu openssl zlib curl ];
 in
   stdenv.mkDerivation rec {
-    version = "2.2.103";
-    netCoreVersion = "2.2.1";
+    version = "2.1.503";
     name = "dotnet-sdk-${version}";
 
     src = fetchurl {
       url = "https://dotnetcli.azureedge.net/dotnet/Sdk/${version}/dotnet-sdk-${version}-linux-x64.tar.gz";
       # use sha512 from the download page
-      sha512 = "777AC6DCD0200BA447392E451A1779F0FBFA548BD620A7BBA3EEBDF35892236C3F10B19FF81D4F64B5BC134923CB47F9CC45EE6B004140E1249582249944DB69";
+      sha512 = "6ACCDF7A4E09B7D6B93D4DF8484191DF1290107CF396BFA85B3DD4A75596E50836143DD7CD10D0239244751A8704C2E4586F21D59361ECF527EF2CD4BC15225C";
     };
 
     unpackPhase = ''
@@ -50,9 +49,12 @@ in
 
     meta = with stdenv.lib; {
       homepage = https://dotnet.github.io/;
-      description = ".NET Core SDK ${version} with .NET Core ${netCoreVersion}";
+      description = ".NET Core SDK ${version}";
       platforms = [ "x86_64-linux" ];
-      maintainers = with maintainers; [ kuznero ];
+      # if dotnet sdk is installed then use it instead of the runtime pkg
+      # refer to sdk/default.nix
+      priority = 100;
+      maintainers = with maintainers; [ ghuntley kuznero ];
       license = licenses.mit;
     };
   }
