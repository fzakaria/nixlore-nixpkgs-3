From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dotnet-runtime: init at 3.0.0
Date: Tue, 24 Sep 2019 21:02:28 +0000
Message-ID: <69382.patch.182abba18464@nixpkgs.nixlore.dev>
In-Reply-To: <69382@nixpkgs.nixlore.dev>
References: <69382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69382/commits/182abba184641185003ac6851bac8b5a52a4ce5b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/dotnet/runtime/default.nix          | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/tools/dotnet/runtime/default.nix

diff --git a/pkgs/development/tools/dotnet/runtime/default.nix b/pkgs/development/tools/dotnet/runtime/default.nix
new file mode 100644
index 000000000000..710f62635c10
--- /dev/null
+++ b/pkgs/development/tools/dotnet/runtime/default.nix
@@ -0,0 +1,53 @@
+{ stdenv, fetchurl
+, autoPatchelfHook
+, curl
+, libkrb5
+, libunwind
+, lttng-ust
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dotnet-runtime";
+  version = "3.0.0";
+
+  src = fetchurl {
+    url = "https://download.visualstudio.microsoft.com/download/pr/a5ff9cbb-d558-49d1-9fd2-410cb1c8b095/a940644f4133b81446cb3733a620983a/dotnet-runtime-${version}-linux-x64.tar.gz";
+    sha256 = "18gz9xa79scdfglxyy1yy0ag5nvv6h0abff4yd1c00mi7jf7p86y";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    curl
+    libkrb5
+    libunwind
+    lttng-ust
+    stdenv.cc.cc
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp -r ./ $out/bin
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/dotnet --info
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://dotnet.github.io/;
+    description = ".NET Core runtime v${version}";
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ jonringer ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ccd80a920918..d83e53a4b8e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -211,6 +211,10 @@ in
 
   dotnetbuildhelpers = callPackage ../build-support/dotnetbuildhelpers { };
 
+  dotnet-runtime = dotnet-runtime_3;
+
+  dotnet-runtime_3 = callPackage ../development/tools/dotnet/runtime/default.nix { };
+
   dotnet-sdk = callPackage ../development/compilers/dotnet/sdk { };
 
   dispad = callPackage ../tools/X11/dispad { };
