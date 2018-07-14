From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] remove shell.nix
Date: Sat, 14 Jul 2018 01:23:19 +0000
Message-ID: <43507.patch.86d43f868201@nixpkgs.nixlore.dev>
In-Reply-To: <43507@nixpkgs.nixlore.dev>
References: <43507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43507/commits/86d43f8682019e9acd201a03449307a840c3cdd7
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/bazel/rules_go/nixos_test.go |  1 -
 pkgs/test/bazel/shell.nix              | 34 --------------------------
 2 files changed, 35 deletions(-)
 delete mode 100644 pkgs/test/bazel/shell.nix

diff --git a/pkgs/test/bazel/rules_go/nixos_test.go b/pkgs/test/bazel/rules_go/nixos_test.go
index b8069f646050..a13eb688f1f3 100644
--- a/pkgs/test/bazel/rules_go/nixos_test.go
+++ b/pkgs/test/bazel/rules_go/nixos_test.go
@@ -3,7 +3,6 @@ package nixos
 import "testing"
 
 func TestAdd(t *testing.T) {
-
 	if want, got := 3, Add(1, 2); want != got {
 		t.Errorf("Add(1, 2): want %d got %d", want, got)
 	}
diff --git a/pkgs/test/bazel/shell.nix b/pkgs/test/bazel/shell.nix
deleted file mode 100644
index 57a8f6175057..000000000000
--- a/pkgs/test/bazel/shell.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-let
-  hostPkgs = import <nixpkgs> {};
-  # Look here for information about how to generate `nixpkgs-version.json`.
-  #  → https://nixos.wiki/wiki/FAQ/Pinning_Nixpkgs
-  pinnedVersion = hostPkgs.lib.importJSON ./nixpkgs-version.json;
-  pinnedPkgs = hostPkgs.fetchFromGitHub {
-    owner = "NixOS";
-    repo = "nixpkgs-channels";
-    inherit (pinnedVersion) rev sha256;
-  };
-
-  bazel = (import pinnedPkgs {}).bazel.overrideAttrs (oa: rec {
-    version = "0.14.1";
-    src = builtins.fetchurl {
-      url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
-      sha256 = "0980zd7w2bbk6x7rjbvkdfkc31dzv600lvqf35x7mbhq4vcdr76l";
-    };
-  });
-in
-
-# This allows overriding nixpkgs by passing `--arg nixpkgs ...`
-{ nixpkgs ? import pinnedPkgs {} }:
-
-nixpkgs.mkShell {
-  buildInputs = with nixpkgs; [
-    bazel
-    go
-    jq
-    nodejs-8_x
-    python2Full
-    python3Full
-    yarn
-  ];
-}
