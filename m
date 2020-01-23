From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] lib/generators: floats are not supported in mkValueStringDefault
Date: Thu, 23 Jan 2020 00:18:42 +0000
Message-ID: <78337.patch.18520b7f3658@nixpkgs.nixlore.dev>
In-Reply-To: <78337@nixpkgs.nixlore.dev>
References: <78337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78337/commits/18520b7f3658f2007c7cbfcaea43edf2becdbb86
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are cut off after a few decimal places; we cannot in good faith
define a default string representation with that.
---
 lib/generators.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/generators.nix b/lib/generators.nix
index a71654bec6c3..a64e94bd5cbd 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -46,7 +46,10 @@ rec {
     else if isList     v then err "lists" v
     # same as for lists, might want to replace
     else if isAttrs    v then err "attrsets" v
+    # functions can’t be printed of course
     else if isFunction v then err "functions" v
+    # let’s not talk about floats. There is no sensible `toString` for them.
+    else if isFloat    v then err "floats" v
     else err "this value is" (toString v);
 
 
