From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] aws-sdk-cpp: enable strictDeps
Date: Wed, 23 Dec 2026 11:45:58 +0000
Message-ID: <606376.patch.309f1c02fba2@nixpkgs.nixlore.dev>
In-Reply-To: <606376@nixpkgs.nixlore.dev>
References: <606376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606376/commits/309f1c02fba2b5840a96a836923c88b9eaecf7b2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-sdk-cpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/aw/aws-sdk-cpp/package.nix b/pkgs/by-name/aw/aws-sdk-cpp/package.nix
index 0aa08cc59f9f..40ace9f7a962 100644
--- a/pkgs/by-name/aw/aws-sdk-cpp/package.nix
+++ b/pkgs/by-name/aw/aws-sdk-cpp/package.nix
@@ -94,6 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
   # propagation is needed for Security.framework to be available when linking
   propagatedBuildInputs = [ aws-crt-cpp ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DBUILD_DEPS=OFF"
   ]
