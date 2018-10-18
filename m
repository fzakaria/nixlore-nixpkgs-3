From: "Daniel Rutz" <info@danielrutz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add type port as an alias to u16
Date: Thu, 18 Oct 2018 21:56:51 +0000
Message-ID: <48687.patch.161c0765ad0e@nixpkgs.nixlore.dev>
In-Reply-To: <48687@nixpkgs.nixlore.dev>
References: <48687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48687/commits/161c0765ad0e40408aeef07c2db896d185e66522
X-GitHub-Login: danielrutz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index ca6794e274c3..d1ece2402ad7 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -169,6 +169,9 @@ rec {
         # s32 = sign 32 4294967296;
       };
 
+    # Alias of u16 for a port number
+    port = ints.u16;
+
     float = mkOptionType rec {
         name = "float";
         description = "floating point number";
