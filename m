From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] google-cloud-cpp: add upstream patch for openssl 4 compat (ref 492506)
Date: Thu, 10 Dec 2026 21:06:03 +0000
Message-ID: <600497.patch.fc7242feca07@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/fc7242feca070339c01ffc36e248d2601645b8e5
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is an interim solution until pr 492506 lands. it's been sitting for
a long time so we're just grabbing this commit so we don't have to think
about unrelated breakage along the way. we'll try to find time to review
that one at some point…
---
 pkgs/by-name/go/google-cloud-cpp/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/go/google-cloud-cpp/package.nix b/pkgs/by-name/go/google-cloud-cpp/package.nix
index 632ff4a219f1..505e28ee6339 100644
--- a/pkgs/by-name/go/google-cloud-cpp/package.nix
+++ b/pkgs/by-name/go/google-cloud-cpp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   replaceVars,
   c-ares,
   cmake,
@@ -47,6 +48,14 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./hardcode-googleapis-path.patch {
       url = googleapis;
     })
+
+    # this is included in an upstream release, but we're WAY behind on
+    # google-cloud-cpp versions
+    (fetchpatch {
+      name = "openssl4-compat.patch";
+      url = "https://github.com/googleapis/google-cloud-cpp/commit/b67a379263b6fc36fcfcbe779df02b6eec573f2a.patch";
+      hash = "sha256-YVd19JS/25Hx5ZVF6UC08U0h9DhzyHf8Bvm53PTXzQk=";
+    })
   ];
 
   # After 30acc3c, the configPhase fails with:
