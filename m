From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dropbear: adopt package
Date: Thu, 17 Dec 2026 16:32:43 +0000
Message-ID: <603832.patch.5f0c8580c6cb@nixpkgs.nixlore.dev>
In-Reply-To: <603832@nixpkgs.nixlore.dev>
References: <603832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603832/commits/5f0c8580c6cb2713d2b1fcbea458ef2b797ace73
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add self as maintainer

(cherry picked from commit f3eb3e922bd37dd2b71bdc9fc6bc9dbf99c34885)
---
 pkgs/by-name/dr/dropbear/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/dropbear/package.nix b/pkgs/by-name/dr/dropbear/package.nix
index c0bc1d7333a8..6cd5364963f4 100644
--- a/pkgs/by-name/dr/dropbear/package.nix
+++ b/pkgs/by-name/dr/dropbear/package.nix
@@ -91,6 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://matt.ucc.asn.au/dropbear/releases";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      debtquity
+    ];
   };
 })
