From: "h" <h@h.wer.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfpm: fix reproducibility
Date: Thu, 10 Dec 2026 10:14:56 +0000
Message-ID: <600270.patch.972f38fb5e0e@nixpkgs.nixlore.dev>
In-Reply-To: <600270@nixpkgs.nixlore.dev>
References: <600270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600270/commits/972f38fb5e0ed923855337b8c72696e0f8561db7
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfpm/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nf/nfpm/package.nix b/pkgs/by-name/nf/nfpm/package.nix
index c50432cca235..cfd811d0930a 100644
--- a/pkgs/by-name/nf/nfpm/package.nix
+++ b/pkgs/by-name/nf/nfpm/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   installShellFiles,
   buildPackages,
+  fetchpatch2,
 }:
 
 buildGoModule (finalAttrs: {
@@ -18,7 +19,21 @@ buildGoModule (finalAttrs: {
     hash = "sha256-hbziinobX8usa6Rfzrf7tm/3qDj6PtUhife/C2/9zCM=";
   };
 
-  vendorHash = "sha256-Ov5Jb2O3IhOFhvADXqZ8Cq+HZ2KBH4dRvUwlQFNbQ5k=";
+  vendorHash = "sha256-91bYCZR5H04VYKySrjCDAoYosjbY8EnpRh7B+mClQ38=";
+
+  overrideModAttrs = {
+    postBuild = ''
+      patch -p1 < ${
+        fetchpatch2 {
+          url = "https://github.com/c-tonneslan/mango/commit/ed7b1494e457c0c5e3d99e0630b519b42d6a45dd.patch?full_index=1";
+          name = "mango-use-SOURCE_DATE_EPOCH.patch";
+          hash = "sha256-CwhfwXaw7LYxEPh4VNs+6Qm8CV1JLKKIwbAOdsYo+xI=";
+          extraPrefix = "vendor/github.com/muesli/mango/";
+          stripLen = 1;
+        }
+      }
+    '';
+  };
 
   ldflags = [
     "-s"
