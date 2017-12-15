From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchMaven: init
Date: Fri, 15 Dec 2017 02:30:50 +0000
Message-ID: <32695.patch.0cfda0b162f6@nixpkgs.nixlore.dev>
In-Reply-To: <32695@nixpkgs.nixlore.dev>
References: <32695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32695/commits/0cfda0b162f61a561ae83824cf53b61d68b21f4a
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchMaven/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/build-support/fetchMaven/default.nix

diff --git a/pkgs/build-support/fetchMaven/default.nix b/pkgs/build-support/fetchMaven/default.nix
new file mode 100644
index 000000000000..b7d6cc6bb211
--- /dev/null
+++ b/pkgs/build-support/fetchMaven/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, maven }: { src, sha256 }:
+
+stdenv.mkDerivation {
+  name = "maven-repo";
+
+  outputHashAlgo = "sha256";
+  outputHash = sha256;
+  outputHashMode = "recursive";
+
+  nativeBuildInputs = [ maven ];
+
+  buildCommand = ''
+    ln -s ${src}/* .
+
+    # Unfortunately, dependency:go-offline phase can't infer dependencies injected
+    # at build time by some Maven plugins, which makes it impossible to fetch all
+    # dependencies without the first build...
+    mvn -Dmaven.repo.local=$out package
+
+    find $out \( -name _remote.repositories -or -name \*.lastUpdated \) -delete
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfc55ce41377..aa23de7ae1d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -166,6 +166,8 @@ with pkgs;
 
   mht2htm = callPackage ../tools/misc/mht2htm { };
 
+  fetchMaven = callPackage ../build-support/fetchMaven { };
+
   fetchpatch = callPackage ../build-support/fetchpatch { };
 
   fetchs3 = callPackage ../build-support/fetchs3 { };
