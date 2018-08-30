From: "James Deikun" <james.deikun@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: debian-style version comparison
Date: Thu, 30 Aug 2018 18:27:36 +0000
Message-ID: <45801.patch.e0ec10a8de28@nixpkgs.nixlore.dev>
In-Reply-To: <45801@nixpkgs.nixlore.dev>
References: <45801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45801/commits/e0ec10a8de286beef1bb05098d61a2854518040a
X-GitHub-Login: xplat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix            |  3 ++
 lib/versioning/debian.nix  | 63 ++++++++++++++++++++++++++++++++++++++
 lib/versioning/default.nix |  6 ++++
 lib/versioning/tools.nix   | 14 +++++++++
 4 files changed, 86 insertions(+)
 create mode 100644 lib/versioning/debian.nix
 create mode 100644 lib/versioning/default.nix
 create mode 100644 lib/versioning/tools.nix

diff --git a/lib/default.nix b/lib/default.nix
index dd6fcec75e21..f981ceefa092 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -48,6 +48,9 @@ let
     # Eval-time filesystem handling
     filesystem = callLibs ./filesystem.nix;
 
+    # Alternate version comparison strategies
+    versioning = callLibs ./versioning;
+
     # back-compat aliases
     platforms = systems.forMeta;
 
diff --git a/lib/versioning/debian.nix b/lib/versioning/debian.nix
new file mode 100644
index 000000000000..e3ab10ce2ff9
--- /dev/null
+++ b/lib/versioning/debian.nix
@@ -0,0 +1,63 @@
+{lib, tools}:
+with builtins;
+with tools;
+let
+  injectVersionLetter = s:
+    let m = match "([a-zA-Z]+).*|([0-9]|$).*|([-+.~]).*" s; in
+    if m == null then
+      throw "unexpected in version: ${m}"
+    else
+      let letters = head m; in
+      let numbers = head (tail m); in
+      let punc = head (tail (tail m)); in
+      if letters != null then
+        letters + injectVersionLetter (substring (stringLength letters) (stringLength s) s)
+      else if numbers != null then
+        injectVersionNumber s
+      else if punc == "~" then
+        "!" + injectVersionLetter (substring 1 (stringLength s) s)
+      else
+        "~" + injectVersionPunc s;
+  injectVersionPunc = s:
+    let m = match "([a-zA-Z]).*|([0-9]|$).*|([-+.~]).*" s; in
+    if m == null then
+      throw "unexpected in version: ${m}"
+    else
+      let letters = head m; in
+      let numbers = head (tail m); in
+      let punc = head (tail (tail m)); in
+      if letters != null then
+        "$" + injectVersionLetter s
+      else if numbers != null then
+        "#" + injectVersionNumber s
+      else if punc == "~" then
+        "!" + injectVersionLetter (substring 1 (stringLength s) s)
+      else
+        punc + injectVersionLetter (substring 1 (stringLength s) s);
+  injectVersionNumber = s:
+    let m = match "0*([0-9]+|$).*" s; in
+    if m == null then
+      throw "unexpected in version: ${m}"
+    else if (head m) == "" then
+      "0"
+    else
+      levenCode (head m) + injectVersionPunc (substring (stringLength (head m)) (stringLength s) s);
+  injectVersionWithEpoch = s:
+    let m = match "([0-9]+):(.*)" s; in
+    if m == null then
+      "0" + injectVersionLetter s
+    else
+      let m = match "0*([0-9])*:(.*)" s; in
+      levenCode (head m) + injectVersionLetter (head (tail m));
+  injectRevision = s:
+    let m = match "(.*)-(.*)" s; in
+    if m == null then
+      injectVersionWithEpoch s + "0"
+    else
+      injectVersionWithEpoch (head m) + injectVersionLetter (head (tail m));
+  in
+{
+  plainVersion = mkVersioner injectVersionLetter;
+  version = mkVersioner injectVersionWithEpoch;
+  revision = mkVersioner injectRevision;
+}
diff --git a/lib/versioning/default.nix b/lib/versioning/default.nix
new file mode 100644
index 000000000000..3fdd20f93028
--- /dev/null
+++ b/lib/versioning/default.nix
@@ -0,0 +1,6 @@
+{lib}:
+rec {
+  tools = import ./tools.nix {inherit lib;};
+  debian = import ./debian.nix {inherit lib tools;};
+  number = with tools; mkVersioner levenCode;
+}
diff --git a/lib/versioning/tools.nix b/lib/versioning/tools.nix
new file mode 100644
index 000000000000..2de14317c62f
--- /dev/null
+++ b/lib/versioning/tools.nix
@@ -0,0 +1,14 @@
+{lib}:
+with builtins;
+rec {
+  levenCode = n:
+    let l = stringLength n; in
+    if l == 0 then "0"
+    else if l == 1 && n < "9" then n
+    else "9" + levenCode (toString l) + n;
+  mkVersioner = inject: rec {
+    inherit inject;
+    extract = x: if isString x then inject x else inject (lib.getVersion x);
+    compare = x: y: lib.compare (extract x) (extract y);
+  };
+}
