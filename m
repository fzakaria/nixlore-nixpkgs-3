From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] eigen_5: remove CMakeFiles from doc output
Date: Tue, 29 Dec 2026 01:02:33 +0000
Message-ID: <608758.patch.717f0975619a@nixpkgs.nixlore.dev>
In-Reply-To: <608758@nixpkgs.nixlore.dev>
References: <608758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608758/commits/717f0975619ac31be2b56c4aab72664e16a5113b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigen_5/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ei/eigen_5/package.nix b/pkgs/by-name/ei/eigen_5/package.nix
index f2886ad5e512..24269e991d5a 100644
--- a/pkgs/by-name/ei/eigen_5/package.nix
+++ b/pkgs/by-name/ei/eigen_5/package.nix
@@ -63,6 +63,11 @@ stdenv.mkDerivation (finalAttrs: {
     cmake --build . -t install-doc
   '';
 
+  preFixup = lib.optionalString withDoc ''
+    # Remove ~100MB worth of junk
+    rm -rf $doc/share/doc/Eigen3/{examples,snippets,special_examples,}/CMakeFiles
+  '';
+
   # tests are super long and mostly flaky
   doCheck = false;
 
