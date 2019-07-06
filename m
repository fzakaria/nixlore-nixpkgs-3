From: "Scott Olson" <scott@solson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cue: init at 0.0.3
Date: Sat, 06 Jul 2019 03:44:54 +0000
Message-ID: <64367.patch.ef70010d10fe@nixpkgs.nixlore.dev>
In-Reply-To: <64367@nixpkgs.nixlore.dev>
References: <64367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64367/commits/ef70010d10fe66a58f198ea1a3191afa27926f02
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cue/default.nix | 27 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/tools/cue/default.nix

diff --git a/pkgs/development/tools/cue/default.nix b/pkgs/development/tools/cue/default.nix
new file mode 100644
index 000000000000..4187d0629509
--- /dev/null
+++ b/pkgs/development/tools/cue/default.nix
@@ -0,0 +1,27 @@
+{ buildGoModule, fetchgit, stdenv }:
+
+buildGoModule rec {
+  pname = "cue";
+  version = "0.0.3";
+
+  src = fetchgit {
+    url = "https://cue.googlesource.com/cue";
+    rev = "v${version}";
+    sha256 = "1abvvgicr64ssiprkircih2nrbcr1yqxf1qkl21kh0ww1xfp0rw7";
+  };
+
+  modSha256 = "0r5vbplcfq1rsp2jnixq6lfbpcv7grf0q38na76qy7pjb57zikb6";
+
+  subPackages = [ "cmd/cue" ];
+
+  buildFlagsArray = [
+    "-ldflags=-X cuelang.org/go/cmd/cue/cmd.version=${version}"
+  ];
+
+  meta = {
+    description = "A data constraint language which aims to simplify tasks involving defining and using data.";
+    homepage = https://cue.googlesource.com/cue;
+    maintainers = with stdenv.lib.maintainers; [ solson ];
+    license = stdenv.lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2c1c10f5cf8..b6a6dec9eba0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -736,6 +736,8 @@ in
 
   crumbs = callPackage ../applications/misc/crumbs { };
 
+  cue = callPackage ../development/tools/cue { };
+
   deskew = callPackage ../applications/graphics/deskew { };
 
   detect-secrets = python3Packages.callPackage ../development/tools/detect-secrets { };
