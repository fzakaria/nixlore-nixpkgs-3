From: "Remy Goldschmidt" <remygoldschmidt@awakenetworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/string: added parseDomain and parseEmail
Date: Tue, 25 Jul 2017 21:13:45 +0000
Message-ID: <27648.patch.eb9664fcd16f@nixpkgs.nixlore.dev>
In-Reply-To: <27648@nixpkgs.nixlore.dev>
References: <27648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27648/commits/eb9664fcd16fd880de2644a11aa52cdc5ddbe630
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix    | 104 +++++++++++++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix |  34 +++++++++++++++
 2 files changed, 138 insertions(+)

diff --git a/lib/strings.nix b/lib/strings.nix
index a03694d1b1d7..9ff730c3a0c4 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -497,4 +497,108 @@ rec {
        => "1.0"
   */
   fileContents = file: removeSuffix "\n" (builtins.readFile file);
+
+  /* Parse a domain name, as described by IETF RFC 1035.
+     This function does not support internationalized domain names.
+
+     Example:
+       parseDomain "nixos.org"
+       => { components = ["nixos" "org"]; }
+
+       parseDomain "foo.bar.baz"
+       => { components = ["foo" "bar" "baz"]; }
+
+       parseDomain "foo"
+       => { components = ["foo"]; }
+
+       parseDomain ""
+       => { components = []; }
+
+       parseDomain "...."
+       => null
+
+       parseDomain "foo..bar"
+       => null
+
+       parseDomain "foo."
+       => null
+
+       parseDomain ".foo"
+       => null
+  */
+  parseDomain = domain: (
+    with rec {
+      b = builtins;
+      stripWhitespace = input: (
+        concatStrings
+        (b.filter (x: !(b.elem x [" " "\n" "\r"])) (stringToCharacters input)));
+      regex = stripWhitespace ''
+        (      [[:alpha:]] ([[:alnum:]\-]* [[:alnum:]])?
+          ([.] [[:alpha:]] ([[:alnum:]\-]* [[:alnum:]])? )*
+        )?
+      '';
+      mayFail = b.tryEval (
+        assert b.isString domain;
+        assert b.stringLength domain >= 0;
+        assert b.stringLength domain <= 253;
+        assert b.match ("^" + regex + "$") domain != null;
+        with { split = if domain == "" then [] else splitString "." domain; };
+        assert (b.filter (x: x == "") split) == [];
+        { components = split; });
+    };
+    if mayFail.success then mayFail.value else null);
+
+  /* Parse an email contained in a string. This will accept some invalid email
+     addresses; in particular, there are no restrictions on the characters used
+     in the local-part and the domain other than:
+
+     1. The local-part and domain cannot contain an "@" character.
+     2. The local-part and domain cannot begin with a "." character.
+     3. The local-part and domain cannot end with a "." character.
+
+     This parser should accept all valid email addresses as described in
+     section 3.4 of IETF RFC 5322.
+
+     Example:
+       parseEmail "hydra@nixos.org"
+       => { domain = "nixos.org"; localPart = "hydra"; }
+
+       parseEmail "hydra(comment)@nixos.org"
+       => { domain = "nixos.org"; localPart = "hydra(comment)"; }
+
+       parseEmail "\"quoted\"@nixos.org"
+       => { domain = "nixos.org"; localPart = "\"quoted\""; }
+
+       parseEmail ""
+       => null
+
+       parseEmail "invalid"
+       => null
+
+       parseEmail "invalid@"
+       => null
+
+       parseEmail ".invalid@nixos.org"
+       => null
+
+       parseEmail "invalid.@nixos.org"
+       => null
+
+       parseEmail "invalid@garbage@nixos.org"
+       => null
+  */
+  parseEmail = email: (
+    with rec {
+      b = builtins;
+      regex   = "^([^.@][^@]*[^.@]|[^.@])@([^.@][^@]*[^.@]|[^.@])$";
+      matched = b.match regex email;
+      mayFail = b.tryEval (
+        assert (b.isString email) && (b.stringLength email <= 254);
+        assert (b.isList matched) && (b.length matched == 2);
+        with { localPart = b.elemAt matched 0; domain = b.elemAt matched 1; };
+        assert (b.isString localPart) && (b.stringLength localPart <= 64);
+        assert (b.isString domain)    && (b.stringLength domain    <= 255);
+        { inherit localPart domain; });
+    };
+    if mayFail.success then mayFail.value else null);
 }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 4c4c06fe78da..722734be4fe8 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -87,6 +87,40 @@ runTests {
     expected = [ "2001" "db8" "0" "0042" "" "8a2e" "370" "" ];
   };
 
+  testParseDomain = {
+    expr = map strings.parseDomain [
+      "nixos.org" "foo.bar.baz" "foo" ""
+      "...." "foo..bar" "foo." ".foo"
+    ];
+    expected = [
+      { components = ["nixos" "org"]; }
+      { components = ["foo" "bar" "baz"]; }
+      { components = ["foo"]; }
+      { components = []; }
+      null null null null
+    ];
+  };
+
+  testParseEmail = {
+    expr = map strings.parseEmail [
+      "hydra@nixos.org"
+      "hydra(comment)@nixos.org"
+      "\"quoted\"@nixos.org"
+      ""
+      "invalid"
+      "invalid@"
+      ".invalid@nixos.org"
+      "invalid.@nixos.org"
+      "invalid@garbage@nixos.org"
+    ];
+    expected = [
+      { localPart = "hydra";          domain = "nixos.org"; }
+      { localPart = "hydra(comment)"; domain = "nixos.org"; }
+      { localPart = "\"quoted\"";     domain = "nixos.org"; }
+      null null null null null null
+    ];
+  };
+
   testIsStorePath =  {
     expr =
       let goodPath =
