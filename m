From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.strings.hasStorePathPrefix: init
Date: Tue, 26 May 2026 20:33:47 +0000
Message-ID: <524577.patch.c96f5aaac2a1@nixpkgs.nixlore.dev>
In-Reply-To: <524577@nixpkgs.nixlore.dev>
References: <524577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524577/commits/c96f5aaac2a12630f9468aded78c54754f9e4ef7
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix    | 94 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 44 ++++++++++++++++++++++
 2 files changed, 138 insertions(+)

diff --git a/lib/strings.nix b/lib/strings.nix
index b917772015f7..fbbb50d443ca 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -2755,6 +2755,100 @@ rec {
     else
       false;
 
+  /**
+    Whether a value `x`
+    has a [store path](https://nixos.org/manual/nix/stable/store/store-path.html#store-path)
+    as a prefix.
+
+    :::{.note}
+    This function has identical logic to the function under the same name in
+    `lib.path`, but while the `lib.path` equivalent errors on non-path inputs,
+    this function accepts any type, and return false if the type can't be
+    coerced to a string.
+
+    This function is also slightly faster, as it works with the string
+    representation of the path, rather than splitting the path into components
+    :::
+
+    # Inputs
+
+    `x`
+
+    : 1\. Function argument
+
+    # Type
+
+    ```
+    hasStorePathPrefix :: Any -> Bool
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.strings.hasStorePathPrefix` usage example
+
+    ```nix
+    # Subpaths of derivation outputs have a store path as a prefix
+    hasStorePathPrefix /nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo/bar/baz
+    => true
+
+    # The store directory itself is not a store path
+    hasStorePathPrefix /nix/store
+    => false
+
+    # Derivations and their string representations are both store paths
+    hasStorePathPrefix pkgs.git && hasStorePathPrefix /nix/store/bcnisk3ydfgv26v2gw3zlky24g00yww2-git-2.54.0
+    => true
+
+    # Store derivations are also store paths themselves
+    hasStorePathPrefix /nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo.drv
+    => true
+
+    # Paths outside the Nix store don't have a store path prefix
+    hasStorePathPrefix /home/user
+    => false
+
+    # Not all paths under the Nix store are store paths
+    hasStorePathPrefix /nix/store/.links/10gg8k3rmbw8p7gszarbk7qyd9jwxhcfq9i6s5i0qikx8alkk4hq
+    => false
+
+    # Values that can't be coerced to a string are rejected
+    isStorePath [] || isStorePath 42 || isStorePath {} || …
+    => false
+    ```
+
+    :::
+  */
+  hasStorePathPrefix =
+    let
+      withoutStorePrefix = removePrefix (storeDir + "/");
+      # NOTE: We could change the hash regex to be [0-9a-df-np-sv-z],
+      # because these are the actual ASCII characters used by Nix's base32 implementation,
+      # but this is not fully specified, so let's tie this too much to the currently implemented concept of store paths.
+      # Similar reasoning applies to the validity of the name part.
+      # We care more about discerning store path-ness on realistic values. Making it airtight would be fragile and slow.
+      matchFirstComponent = match ".{32}-[^/]+.*";
+      matchCaDrv = match "/[0-9a-z]{52}(/.*)?";
+    in
+    x:
+    if isStringLike x then
+      let
+        str = toString x;
+        afterStorePath = withoutStorePrefix str;
+      in
+      # path starts with the store directory (typically /nix/store),
+      # and is not the store directory itself, meaning there's at least one extra component
+      str != afterStorePath
+      # and the first component after the store directory has the expected format.
+      && matchFirstComponent afterStorePath != null
+      # alternatively match content‐addressed derivations, which _currently_ do
+      # not have a store directory prefix.
+      # This is a workaround for https://github.com/NixOS/nix/issues/12361 which
+      # was needed during the experimental phase of ca-derivations and should be
+      # removed once the issue has been resolved.
+      || matchCaDrv str != null
+    else
+      false;
+
   /**
     Parse a string as an int. Does not support parsing of integers with preceding zero due to
     ambiguity between zero-padded and octal numbers. See `toIntBase10`.
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e44bf7cee071..092387feaa77 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -126,6 +126,8 @@ let
     xor
     ;
 
+  inherit (lib.strings) hasStorePathPrefix storeDir;
+
   testingThrow = expr: {
     expr = (builtins.tryEval (builtins.seq expr "didn't throw"));
     expected = {
@@ -1133,6 +1135,48 @@ runTests {
     };
   };
 
+  testHasStorePathPrefix = {
+    expr = {
+      root = hasStorePathPrefix /.;
+      storeDir = hasStorePathPrefix storeDir;
+      nonAbsolute = hasStorePathPrefix "./foo";
+      absoluteNotInStore = hasStorePathPrefix /home/user;
+      derivationOutput = hasStorePathPrefix (storeDir + "/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo");
+      derivationOutputSubpath = hasStorePathPrefix (
+        storeDir + "/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo/bar/baz"
+      );
+      storeDerivation = hasStorePathPrefix (storeDir + "/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo.drv");
+      links = hasStorePathPrefix (
+        storeDir + "/.links/10gg8k3rmbw8p7gszarbk7qyd9jwxhcfq9i6s5i0qikx8alkk4hq"
+      );
+      contentAddressedOutput = hasStorePathPrefix "/1121rp0gvr1qya7hvy925g5kjwg66acz6sn1ra1hca09f1z5dsab";
+      contentAddressedOutputSubpath = hasStorePathPrefix "/1121rp0gvr1qya7hvy925g5kjwg66acz6sn1ra1hca09f1z5dsab/foo/bar";
+
+      otherTypes = {
+        attrset = hasStorePathPrefix { };
+        list = hasStorePathPrefix [ ];
+        int = hasStorePathPrefix 1;
+      };
+    };
+    expected = {
+      root = false;
+      storeDir = false;
+      nonAbsolute = false;
+      absoluteNotInStore = false;
+      derivationOutput = true;
+      derivationOutputSubpath = true;
+      storeDerivation = true;
+      links = false;
+      contentAddressedOutput = true;
+      contentAddressedOutputSubpath = true;
+      otherTypes = {
+        attrset = false;
+        list = false;
+        int = false;
+      };
+    };
+  };
+
   testEscapeXML = {
     expr = escapeXML ''"test" 'test' < & >'';
     expected = "&quot;test&quot; &apos;test&apos; &lt; &amp; &gt;";
