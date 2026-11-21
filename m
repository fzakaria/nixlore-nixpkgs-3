From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] badvpn: Mark as unmaintained upstrean in knownVulnerabilities
Date: Sat, 21 Nov 2026 12:32:55 +0000
Message-ID: <591265.patch.8807658f8656@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/8807658f8656e666d4fdedc73674c1ea159c6cb5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123255.eS6ISefdCCK8ujqzojuu5baTTaGyOqHoShuGrHYEA_0@z>

---
 pkgs/by-name/ba/badvpn/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ba/badvpn/package.nix b/pkgs/by-name/ba/badvpn/package.nix
index cee4346e0ce1..66d07018d2da 100644
--- a/pkgs/by-name/ba/badvpn/package.nix
+++ b/pkgs/by-name/ba/badvpn/package.nix
@@ -55,5 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ raskin ];
     platforms = lib.platforms.linux;
+    knownVulnerabilities = [
+      "The source repository has been archived and unmaintained upstream since 2021-08-22."
+    ];
   };
 })
