From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mtr: fix build on darwin
Date: Thu, 24 Dec 2026 15:48:05 +0000
Message-ID: <606959.patch.ac86060347cc@nixpkgs.nixlore.dev>
In-Reply-To: <606959@nixpkgs.nixlore.dev>
References: <606959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606959/commits/ac86060347cca77652a8d6dd19930426de9629d2
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtr/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/mt/mtr/package.nix b/pkgs/by-name/mt/mtr/package.nix
index 6e09ea2082a0..454c72ec9276 100644
--- a/pkgs/by-name/mt/mtr/package.nix
+++ b/pkgs/by-name/mt/mtr/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   autoreconfHook,
   pkg-config,
   libcap,
@@ -22,6 +23,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-WTrghvHOaysXzJxqllhq/G9+rIsVIXznwtP0UodXQiw=";
   };
 
+  patches = [
+    # https://github.com/traviscross/mtr/pull/669
+    (fetchpatch2 {
+      url = "https://github.com/traviscross/mtr/commit/81fded1cf449af7f53ea537904dc13c520df8bd4.patch";
+      hash = "sha256-1GlmoB8wLAZ2Awl1RQXQVoRMdv3nfyO3C85uXhT/jLQ=";
+    })
+  ];
+
   # we need this before autoreconfHook does its thing
   postPatch = ''
     echo ${version} > .tarball-version
