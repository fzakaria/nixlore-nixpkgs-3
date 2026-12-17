From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurral: fix date-dependent tests on 3.2.0
Date: Thu, 17 Dec 2026 19:37:35 +0000
Message-ID: <603899.patch.54210d2dc7e5@nixpkgs.nixlore.dev>
In-Reply-To: <603899@nixpkgs.nixlore.dev>
References: <603899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603899/commits/54210d2dc7e5c0aed524abf898a96c60b2eeb549
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6
Not-cherry-picked-because: master has Aurral 3.4.0, which already includes the upstream fix; release-26.11 needs a patch for 3.2.0.
---
 pkgs/by-name/au/aurral/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
index e152fbbf65e3..432a18a321e1 100644
--- a/pkgs/by-name/au/aurral/package.nix
+++ b/pkgs/by-name/au/aurral/package.nix
@@ -7,6 +7,7 @@
   cloudflared,
   procps,
   fetchFromGitHub,
+  fetchpatch,
   gitMinimal,
   patchelf,
   cacert,
@@ -45,6 +46,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-F8Ua3NhkTB/4wkDq56R9nvGYRG4nKlldDfor9Gxf43w=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/lklynet/aurral/commit/37b359b228daa762494390907ce25a25ad35cbd7.patch";
+      includes = [ ".tests/discovery/mixes.test.ts" ];
+      hash = "sha256-Oewo4H8wOBL4WSxWXxD+9tlKd+1nle68S4JbIOC70V0=";
+    })
+  ];
+
   postPatch = relaxNodeVersion;
 
   pnpmDeps = fetchPnpmDeps {
