From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] lib: Add notion of a monoid. WIP need tests!
Date: Thu, 29 Nov 2018 06:14:17 +0000
Message-ID: <51213.patch.ef718fec4eaa@nixpkgs.nixlore.dev>
In-Reply-To: <51213@nixpkgs.nixlore.dev>
References: <51213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51213/commits/ef718fec4eaa03484c1a85ef8a1c16407257386a
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix |  1 +
 lib/monoid.nix  | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 lib/monoid.nix

diff --git a/lib/default.nix b/lib/default.nix
index d7a05fec8338..4c7173aec5e6 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -20,6 +20,7 @@ let
     lists = callLibs ./lists.nix;
     strings = callLibs ./strings.nix;
     stringsWithDeps = callLibs ./strings-with-deps.nix;
+    monoid = callLibs ./monoid.nix;
 
     # packaging
     customisation = callLibs ./customisation.nix;
diff --git a/lib/monoid.nix b/lib/monoid.nix
new file mode 100644
index 000000000000..88be268bdc6f
--- /dev/null
+++ b/lib/monoid.nix
@@ -0,0 +1,17 @@
+{ lib }:
+
+# TODO say what monoid is I suppose
+
+{
+
+  list = {
+    identity = [];
+    append = lib.trivial.concat;
+  };
+
+  attrset = {
+    identity = {};
+    append = lib.trivial.mergeAttrs;
+  };
+
+}
