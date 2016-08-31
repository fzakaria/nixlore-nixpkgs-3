From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/59] make-test.nix: remove file
Date: Wed, 31 Aug 2016 05:14:43 +0000
Message-ID: <18142.patch.81b9043fc4a8@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/81b9043fc4a8e65c908f2418d8714ff1256fb7eb
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/make-test.nix | 5 -----
 1 file changed, 5 deletions(-)
 delete mode 100644 nixos/tests/make-test.nix

diff --git a/nixos/tests/make-test.nix b/nixos/tests/make-test.nix
deleted file mode 100644
index f3e26aa7e74d..000000000000
--- a/nixos/tests/make-test.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-f: { system ? builtins.currentSystem, ... } @ args:
-
-with import ../lib/testing.nix { inherit system; };
-
-makeTest (if builtins.isFunction f then f (args // { inherit pkgs; inherit (pkgs) lib; }) else f)
