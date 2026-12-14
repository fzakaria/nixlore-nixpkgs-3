From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.deps_nix: init at 3.3.0
Date: Mon, 14 Dec 2026 04:22:23 +0000
Message-ID: <602179.patch.92ec49c8c7d7@nixpkgs.nixlore.dev>
In-Reply-To: <602179@nixpkgs.nixlore.dev>
References: <602179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602179/commits/92ec49c8c7d78ca87aded231fd920668d95dfdb3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix     |  1 +
 .../beam-modules/deps_nix/default.nix         | 49 +++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/beam-modules/deps_nix/default.nix

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 686fedb24d6d..b59983b0b13f 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -66,6 +66,7 @@ makeScopeWithSplicing' {
       # Remove old versions of elixir, when the supports fades out:
       # https://hexdocs.pm/elixir/compatibility-and-deprecations.html
 
+      deps_nix = callPackage ./deps_nix { };
       ex_doc = callPackage ./ex_doc { };
 
       elixir-ls = callPackage ./elixir-ls { };
diff --git a/pkgs/development/beam-modules/deps_nix/default.nix b/pkgs/development/beam-modules/deps_nix/default.nix
new file mode 100644
index 000000000000..dd5b7f10b4ca
--- /dev/null
+++ b/pkgs/development/beam-modules/deps_nix/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchMixDeps,
+  mixRelease,
+  hex,
+  gnutar,
+  gzip,
+}:
+
+mixRelease (finalAttrs: {
+  pname = "deps_nix";
+  version = "3.3.0";
+
+  src = fetchFromGitHub {
+    owner = "code-supply";
+    repo = "deps_nix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nUwouyY8G6cbc1J5Ub6ARPKXlTcqxHRYkzR6slxuemw=";
+  };
+
+  mixFodDeps = fetchMixDeps {
+    pname = "mix-deps-${finalAttrs.pname}";
+    inherit (finalAttrs) src version;
+    hash = "sha256-Jvzm/CslrWCEt/x89Va5IPb2S2GOaAXaCWKDvkOQEhc=";
+  };
+
+  escriptBinName = "deps_nix";
+
+  postFixup = ''
+    wrapProgram "$out/bin/deps_nix" \
+      --suffix ERL_LIBS : ${hex}/lib/erlang/lib \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          gnutar
+          gzip
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Convert Mix dependencies to Nix derivations";
+    homepage = "https://github.com/code-supply/deps_nix";
+    changelog = "https://github.com/code-supply/deps_nix/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "deps_nix";
+    maintainers = [ lib.maintainers.adamcstephens ];
+  };
+})
