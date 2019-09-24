From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-sdk_3: init at 3.0.100
Date: Tue, 24 Sep 2019 22:05:09 +0000
Message-ID: <69392.patch.c3978355e1b1@nixpkgs.nixlore.dev>
In-Reply-To: <69392@nixpkgs.nixlore.dev>
References: <69392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69392/commits/c3978355e1b1b23a0e1af5abe4a8901321126f49
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/sdk/3.nix | 60 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/compilers/dotnet/sdk/3.nix

diff --git a/pkgs/development/compilers/dotnet/sdk/3.nix b/pkgs/development/compilers/dotnet/sdk/3.nix
new file mode 100644
index 000000000000..b506683840e4
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/sdk/3.nix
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
+    version = "3.0.100";
+    netCoreVersion = "3.0.0";
+    pname = "dotnet-sdk";
+
+    src = fetchurl {
+      url = "https://dotnetcli.azureedge.net/dotnet/Sdk/${version}/${pname}-${version}-linux-x64.tar.gz";
+      # use sha512 from the download page
+      sha512 = "3vxhwqv78z8s9pzq19gn0d35g4340m3zvnv70pglk1cgnk02k9hbh51dsf2j6bgcmdxay8q2719ll7baj1sc7n9287vzkqbk8gs6vbn";
+    };
+
+    sourceRoot = ".";
+
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/bin
+      cp -r ./ $out
+      ln -s $out/dotnet $out/bin/dotnet
+      runHook postInstall
+    '';
+
+    dontPatchelf = true;
+
+    # the dotnet executable cannot be wrapped, must use patchelf.
+    # autoPatchelf isn't able to be used as libicu* and other's aren't
+    # listed under typical binary section
+    postFixup = ''
+      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/dotnet
+      patchelf --set-rpath "${rpath}" $out/dotnet
+      find $out -type f -name "*.so" -exec patchelf --set-rpath '$ORIGIN:${rpath}' {} \;
+    '';
+
+    doInstallCheck = true;
+    installCheckPhase = ''
+      $out/bin/dotnet --info
+    '';
+
+    meta = with stdenv.lib; {
+      homepage = https://dotnet.github.io/;
+      description = ".NET Core SDK ${version} with .NET Core ${netCoreVersion}";
+      platforms = [ "x86_64-linux" ];
+      maintainers = with maintainers; [ jonringer ];
+      license = licenses.mit;
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b63da17c32b..09580faf3bbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -213,6 +213,8 @@ in
 
   dotnet-sdk = callPackage ../development/compilers/dotnet/sdk { };
 
+  dotnet-sdk_3 = callPackage ../development/compilers/dotnet/sdk/3.nix { };
+
   dispad = callPackage ../tools/X11/dispad { };
 
   dump1090 = callPackage ../applications/radio/dump1090 { };
