From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adminer: Mark as insecure
Date: Mon, 28 Dec 2026 04:47:29 +0000
Message-ID: <608350.patch.4b9c46701d64@nixpkgs.nixlore.dev>
In-Reply-To: <608350@nixpkgs.nixlore.dev>
References: <608350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608350/commits/4b9c46701d64ee0245374bb63749d4b1312b1973
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: We cannot backport updates since there has been a major incompatible release: https://php.vrana.cz/adminer-6-0-0.php 26.05 is nearing end of life anyway.
---
 pkgs/by-name/ad/adminer/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ad/adminer/package.nix b/pkgs/by-name/ad/adminer/package.nix
index 099e3f6e9d81..5bbd79a3cb2a 100644
--- a/pkgs/by-name/ad/adminer/package.nix
+++ b/pkgs/by-name/ad/adminer/package.nix
@@ -56,5 +56,12 @@ stdenv.mkDerivation (finalAttrs: {
       sstef
     ];
     platforms = lib.platforms.all;
+    knownVulnerabilities = [
+      "CVE-2026-109347"
+      "CVE-2026-145605"
+      "CVE-2026-100697"
+      "GHSA-g58q-jvwr-x3pg"
+      "GHSA-ppcf-545x-q33p"
+    ];
   };
 })
