From: "Stig Otnes Kolstad" <stigok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] improve error message
Date: Wed, 15 Apr 2020 10:16:53 +0000
Message-ID: <85285.patch.c9e1548f3db8@nixpkgs.nixlore.dev>
In-Reply-To: <85285@nixpkgs.nixlore.dev>
References: <85285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85285/commits/c9e1548f3db8dc063858ffe35cafe5ccc6a3fced
X-GitHub-Login: stigok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index a6e66c392a05..675e353ea04f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -222,7 +222,10 @@ rec {
 
     # Deprecated; should not be used because it quietly concatenates
     # strings, which is usually not what you want.
-    string = warn "types.string is deprecated because it quietly concatenates strings. You probably want types.str instead."
+    string = warn ''
+        types.string is deprecated because it quietly concatenates strings.
+        See https://nixos.org/nixos/manual/#sec-option-types for alternatives.
+      ''
       (separatedString "");
 
     attrs = mkOptionType {
