From: =?utf-8?q?Cl=C3=A9ment_B?= <clement@cbouvet.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Apply suggestion from @iv-nn
Date: Tue, 27 Oct 2026 14:29:54 +0000
Message-ID: <579675.patch.69d4450481c4@nixpkgs.nixlore.dev>
In-Reply-To: <579675@nixpkgs.nixlore.dev>
References: <579675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579675/commits/69d4450481c4ab50c1e94938bbf23f9dadcf7fda
X-GitHub-Login: CLEMENTINATOR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivann <49885246+iv-nn@users.noreply.github.com>
---
 pkgs/by-name/mo/moonfin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moonfin/package.nix b/pkgs/by-name/mo/moonfin/package.nix
index 0dbfac077b18..4c10259e7add 100644
--- a/pkgs/by-name/mo/moonfin/package.nix
+++ b/pkgs/by-name/mo/moonfin/package.nix
@@ -78,7 +78,7 @@ flutter347.buildFlutterApplication (finalAttrs: {
     pubspecSource =
       runCommand "pubspec.lock.json"
         {
-          inherit (moonfin) src;
+          inherit (finalAttrs) src;
           nativeBuildInputs = [ yq-go ];
         }
         ''
