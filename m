From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotnet-runtime_2: init at 2.2.7
Date: Tue, 24 Sep 2019 21:02:29 +0000
Message-ID: <69382.patch.b5ada772b07a@nixpkgs.nixlore.dev>
In-Reply-To: <69382@nixpkgs.nixlore.dev>
References: <69382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69382/commits/b5ada772b07a803d4bfe878256b0a63a4f3ac3c2
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dotnet/runtime/2.nix | 53 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/tools/dotnet/runtime/2.nix

diff --git a/pkgs/development/tools/dotnet/runtime/2.nix b/pkgs/development/tools/dotnet/runtime/2.nix
new file mode 100644
index 000000000000..70ae62fd9ea8
--- /dev/null
+++ b/pkgs/development/tools/dotnet/runtime/2.nix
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
+  version = "2.2.7";
+
+  src = fetchurl {
+    url = "https://download.visualstudio.microsoft.com/download/pr/dc8dd18d-e165-4f58-a821-d657eea08bf1/efd846172658c27dde2d9eafa7d0082e/dotnet-runtime-${version}-linux-x64.tar.gz";
+    sha256 = "11zcikd38k6x0paszfp582pzhsfzvj5kn7yl25n1m09wpp8yhqwd";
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
index d83e53a4b8e8..dae25ba014de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -215,6 +215,8 @@ in
 
   dotnet-runtime_3 = callPackage ../development/tools/dotnet/runtime/default.nix { };
 
+  dotnet-runtime_2 = callPackage ../development/tools/dotnet/runtime/2.nix { };
+
   dotnet-sdk = callPackage ../development/compilers/dotnet/sdk { };
 
   dispad = callPackage ../tools/X11/dispad { };
