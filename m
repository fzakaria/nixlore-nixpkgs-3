From: "Eric Merritt" <eric@sunlightpayments.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] rebar3: remove no longer needed registrySnapshot.nix
Date: Fri, 10 Jun 2016 13:25:38 +0000
Message-ID: <16122.patch.864a0816c468@nixpkgs.nixlore.dev>
In-Reply-To: <16122@nixpkgs.nixlore.dev>
References: <16122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16122/commits/864a0816c468a9de91377dea7bfd6b5115669a9d
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rebar3/registrySnapshot.nix               | 23 -------------------
 1 file changed, 23 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/rebar3/registrySnapshot.nix

diff --git a/pkgs/development/tools/build-managers/rebar3/registrySnapshot.nix b/pkgs/development/tools/build-managers/rebar3/registrySnapshot.nix
deleted file mode 100644
index 378fb382f952..000000000000
--- a/pkgs/development/tools/build-managers/rebar3/registrySnapshot.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{stdenv, writeText, fetchFromGitHub }:
-
-stdenv.mkDerivation rec {
-    name = "hex-registry";
-    rev = "329ae2b";
-    version = "0.0.0+build.${rev}";
-
-    src = fetchFromGitHub {
-        owner = "erlang-nix";
-        repo = "hex-pm-registry-snapshots";
-        inherit rev;
-        sha256 = "1rs3z8psfvy10mzlfvkdzbflgikcnq08r38kfi0f8p5wvi8f8hmh";
-    };
-
-    installPhase = ''
-       mkdir -p "$out/var/hex"
-       zcat "registry.ets.gz" > "$out/var/hex/registry.ets"
-    '';
-
-    setupHook = writeText "setupHook.sh" ''
-        export HEX_REGISTRY_SNAPSHOT="$1/var/hex/registry.ets"
-   '';
-}
