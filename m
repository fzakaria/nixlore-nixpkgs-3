From: "Andy-Zi" <andreas@zieglerit.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libserdes: fix build with glibc 2.44
Date: Sun, 20 Dec 2026 11:37:44 +0000
Message-ID: <605037.patch.65a0a73c5226@nixpkgs.nixlore.dev>
In-Reply-To: <605037@nixpkgs.nixlore.dev>
References: <605037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605037/commits/65a0a73c5226faa8ae4fbfe48e826e8abc18cb7e
X-GitHub-Login: Andy-Zi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (openai/gpt-6.3-astra)
---
 pkgs/by-name/li/libserdes/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/li/libserdes/package.nix b/pkgs/by-name/li/libserdes/package.nix
index 2d0de9342dd6..00a98b46a0a1 100644
--- a/pkgs/by-name/li/libserdes/package.nix
+++ b/pkgs/by-name/li/libserdes/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   perl,
   which,
   rdkafka,
@@ -23,6 +24,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-zEBJD7DOhpxfkAPypCZhygA6uaXIdK4yXZtDiuGA5Yg=";
   };
 
+  patches = [
+    # https://github.com/confluentinc/libserdes/pull/69
+    (fetchpatch {
+      name = "libserdes-glibc-2.44.patch";
+      url = "https://github.com/confluentinc/libserdes/commit/fb54cd58bb617d3f36e028e4eda37cd0a0c54002.patch";
+      hash = "sha256-YAXXr0I73OYbCo3onI0E9/gZjr/1XG9a41rSI6zZti8=";
+    })
+  ];
+
   outputs = [
     "dev"
     "out"
