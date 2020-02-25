From: "Rakesh Gupta" <rakeshgupta4u@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-build-gc: init at nix-build-gc-2020-01-20
Date: Tue, 25 Feb 2020 06:00:19 +0000
Message-ID: <81006.patch.31ff90f707cb@nixpkgs.nixlore.dev>
In-Reply-To: <81006@nixpkgs.nixlore.dev>
References: <81006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81006/commits/31ff90f707cb5913b86cb550b4016de11bdc96c9
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix-build-gc/default.nix                  | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/package-management/nix-build-gc/default.nix

diff --git a/pkgs/tools/package-management/nix-build-gc/default.nix b/pkgs/tools/package-management/nix-build-gc/default.nix
new file mode 100644
index 000000000000..c8267731336d
--- /dev/null
+++ b/pkgs/tools/package-management/nix-build-gc/default.nix
@@ -0,0 +1,38 @@
+{ stdenvNoCC
+, lib
+, fetchFromGitHub
+, makeWrapper
+, coreutils
+, findutils
+, nix
+, stdenv
+}:
+
+stdenvNoCC.mkDerivation rec {
+  name = "nix-build-gc-2020-01-20";
+
+  src = fetchFromGitHub {
+    owner = "MatrixAI";
+    repo = "nix-build-gc";
+    rev = "52df0daba11bea6380e7eceb31617263f1314f5c";
+    sha256 = "05x624h1mb4lmm37z1xvr6bsvspdfxpiy007j4pw3i4jx4wm5nsn";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    install -D -m755 nix-build-gc $out/bin/nix-build-gc
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/nix-build-gc --set PATH ${lib.makeBinPath [ coreutils findutils nix ]}
+  '';
+  meta = with stdenv.lib; {
+    description = "Given a directory, this command will delete all symlinks that point to the /nix/store
+     and garbage collect the associated objects in the store`";
+    homepage    = "https://github.com/MatrixAI/nix-build-gc";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ rakesh4g ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97ef392bce27..e339a2650bd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25219,6 +25219,8 @@ in
   nix-deploy = haskell.lib.justStaticExecutables haskellPackages.nix-deploy;
   nix-diff = haskell.lib.justStaticExecutables haskellPackages.nix-diff;
 
+  nix-build-gc = callPackage ../tools/package-management/nix-build-gc { };
+
   nix-du = callPackage ../tools/package-management/nix-du { };
 
   nix-info = callPackage ../tools/nix/info { };
