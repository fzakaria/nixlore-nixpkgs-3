From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/39] Add flake.nix
Date: Mon, 16 Sep 2019 13:11:12 +0000
Message-ID: <68897.patch.8eaf02b9cd35@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/8eaf02b9cd35def36217d39812b7c656de307c58
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 flake.nix

diff --git a/flake.nix b/flake.nix
new file mode 100644
index 000000000000..9f5434330aa2
--- /dev/null
+++ b/flake.nix
@@ -0,0 +1,23 @@
+{
+  name = "nixpkgs";
+
+  epoch = 2019;
+
+  description = "A collection of packages for the Nix package manager";
+
+  provides = flakes:
+    let pkgs = import ./. {}; in
+    {
+      lib = import ./lib;
+
+      builders = {
+        inherit (pkgs) stdenv fetchurl;
+      };
+
+      packages = {
+        inherit (pkgs) hello nix fuse nlohmann_json boost;
+      };
+
+      legacyPkgs = pkgs;
+    };
+}
