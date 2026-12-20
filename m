From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-llvm: 7.2.0 -> 7.2.1
Date: Sun, 20 Dec 2026 15:45:29 +0000
Message-ID: <605098.patch.192228042ee1@nixpkgs.nixlore.dev>
In-Reply-To: <605098@nixpkgs.nixlore.dev>
References: <605098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605098/commits/192228042ee13a621da0bb3de8a1863a6fc6a605
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-llvm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intel-llvm/package.nix b/pkgs/by-name/in/intel-llvm/package.nix
index 5b77959d2f35..6a49e152c4db 100644
--- a/pkgs/by-name/in/intel-llvm/package.nix
+++ b/pkgs/by-name/in/intel-llvm/package.nix
@@ -51,19 +51,19 @@ let
 
     llvmMajorVersion = "23";
 
-    version = "7.2.0";
+    version = "7.2.1";
 
     src = fetchFromGitHub {
       owner = "intel";
       repo = "llvm";
       tag = "v${self.version}";
-      hash = "sha256-3xhZL+iu68B/kUQ0I0EdVCaqcLlqYK3P0CrJz8X8d8A=";
+      hash = "sha256-CYjBGZm5HjMU4sAuZIo9EdkgJtcvJ2yH/5WpFYOylB8=";
     };
 
     # The commit date of the release tag above, kept in sync by `updateScript`.
     # If you override src, you'll probably also want to override this,
     # as some packages check for this date to decide what features the compiler supports.
-    commitDate = "20261014";
+    commitDate = "20261215";
 
     vc-intrinsics-src = applyPatches {
       src = fetchFromGitHub {
