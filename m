From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fetchArchive: init
Date: Sun, 13 Jan 2019 15:33:01 +0000
Message-ID: <53879.patch.c5a0ecc6436c@nixpkgs.nixlore.dev>
In-Reply-To: <53879@nixpkgs.nixlore.dev>
References: <53879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53879/commits/c5a0ecc6436ccf49fd00a0ac609b37b47efbaf02
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetch-archive/default.nix | 24 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/build-support/fetch-archive/default.nix

diff --git a/pkgs/build-support/fetch-archive/default.nix b/pkgs/build-support/fetch-archive/default.nix
new file mode 100644
index 000000000000..a530be917715
--- /dev/null
+++ b/pkgs/build-support/fetch-archive/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl }: { url, hash, inputs }:
+
+(fetchurl {
+  inherit url;
+
+  name = "source";
+  outputHash = hash;
+
+  downloadToTemp = true;
+  recursiveHash = true;
+
+  postFetch = ''
+    mkdir "$out"
+    cd "$out"
+
+    in="$TMPDIR/${baseNameOf url}"
+    mv "$downloadedFile" "$in"
+    unpackFile "$in"
+
+    chmod -R ugo-w "$out"
+  '';
+}).overrideAttrs (super: {
+  nativeBuildInputs = super.nativeBuildInputs ++ inputs;
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc50e9d44672..868f331fa5b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -217,6 +217,8 @@ in
 
   mht2htm = callPackage ../tools/misc/mht2htm { };
 
+  fetchArchive = callPackage ../build-support/fetch-archive { };
+
   fetchpatch = callPackage ../build-support/fetchpatch { };
 
   fetchs3 = callPackage ../build-support/fetchs3 { };
