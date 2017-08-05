From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] lib/types: remove port type again
Date: Sat, 05 Aug 2017 14:57:53 +0000
Message-ID: <27965.patch.610b98ad1f72@nixpkgs.nixlore.dev>
In-Reply-To: <27965@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965/commits/610b98ad1f7265b63c6f949ae5fe27428cb85943
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be introduced as a taggedUnion, once that type is in nixpkgs.
---
 lib/types.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index cd59a00cfd86..df141885f954 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -167,9 +167,6 @@ rec {
 
       };
 
-    /* A network port number */
-    port = ints.unsigned16;
-
     str = mkOptionType {
       name = "str";
       description = "string";
