From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hdf5plugin: fix sperr test
Date: Mon, 28 Dec 2026 16:01:32 +0000
Message-ID: <608550.patch.4058c2bf19ec@nixpkgs.nixlore.dev>
In-Reply-To: <608550@nixpkgs.nixlore.dev>
References: <608550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608550/commits/4058c2bf19ec40259a752b8477d2aa050f3f6a64
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/hdf5plugin/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/hdf5plugin/default.nix b/pkgs/development/python-modules/hdf5plugin/default.nix
index e61295010267..09170821655a 100644
--- a/pkgs/development/python-modules/hdf5plugin/default.nix
+++ b/pkgs/development/python-modules/hdf5plugin/default.nix
@@ -78,6 +78,12 @@ buildPythonPackage (finalAttrs: {
     # update
     rm -rf src/H5Z-ZFP
     cp --recursive --no-preserve=mode ${h5z-zfp.src} src/H5Z-ZFP
+
+    # TODO remove once https://github.com/silx-kit/hdf5plugin/pull/414 is avaiable in next release
+    substituteInPlace src/hdf5plugin/test.py \
+      --replace-fail \
+        'elif filter_name in ("sz", "zfp"):' \
+        'elif filter_name in ("sperr", "sz", "zfp"):'
   '';
 
   # opt-in to use use system libs instead
