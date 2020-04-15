From: "Stig Otnes Kolstad" <stigok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/types: give usage hint in types.string deprecation message
Date: Wed, 15 Apr 2020 10:16:52 +0000
Message-ID: <85285.patch.cfbb69d209b3@nixpkgs.nixlore.dev>
In-Reply-To: <85285@nixpkgs.nixlore.dev>
References: <85285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85285/commits/cfbb69d209b3ef5030aeb1c2ab3ea77982f35c42
X-GitHub-Login: stigok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 6fd6de7e1fd9..a6e66c392a05 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -222,7 +222,7 @@ rec {
 
     # Deprecated; should not be used because it quietly concatenates
     # strings, which is usually not what you want.
-    string = warn "types.string is deprecated because it quietly concatenates strings"
+    string = warn "types.string is deprecated because it quietly concatenates strings. You probably want types.str instead."
       (separatedString "");
 
     attrs = mkOptionType {
