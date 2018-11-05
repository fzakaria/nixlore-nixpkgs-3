From: "Andy Scott" <andy.g.scott@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bazel: support tools/bazel workspace bootstrap scripts
Date: Mon, 05 Nov 2018 19:20:52 +0000
Message-ID: <49799.patch.1c20a19db182@nixpkgs.nixlore.dev>
In-Reply-To: <49799@nixpkgs.nixlore.dev>
References: <49799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49799/commits/1c20a19db182b16d45df9d4fd16971f1f7973625
X-GitHub-Login: andyscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bazel supports per-workspace bootstrap scripts at $WORKSPACE_ROOT/
tools/bazel. This adds support for this behavior, which is needed
by many Bazel projects (OSS and private).
---
 pkgs/development/tools/build-managers/bazel/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index 19836b412c04..dcb9f5934368 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -192,7 +192,8 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    mv output/bazel $out/bin
+    cp scripts/packages/bazel.sh $out/bin/bazel
+    mv output/bazel $out/bin/bazel-real
     wrapProgram "$out/bin/bazel" --set JAVA_HOME "${runJdk}"
     mkdir -p $out/share/bash-completion/completions $out/share/zsh/site-functions
     mv output/bazel-complete.bash $out/share/bash-completion/completions/bazel
