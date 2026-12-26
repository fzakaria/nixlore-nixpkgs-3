From: "felix" <in@0x23.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] id3: fix build on darwin
Date: Sat, 26 Dec 2026 20:32:03 +0000
Message-ID: <607759.patch.596d22c5aea8@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/596d22c5aea88a7c1fa684cd21011b9d6d7ed2b1
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/id/id3/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/id/id3/package.nix b/pkgs/by-name/id/id3/package.nix
index 0fb5c1829da5..04d017663b8c 100644
--- a/pkgs/by-name/id/id3/package.nix
+++ b/pkgs/by-name/id/id3/package.nix
@@ -18,7 +18,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
-  makeFlags = [ "prefix=$(out)" ];
+  makeFlags = [
+    "prefix=$(out)"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "LDFLAGS=-liconv" ];
 
   meta = {
     description = "Portable command-line mass tagger";
