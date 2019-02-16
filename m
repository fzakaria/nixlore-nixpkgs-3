From: "Carlos Morera de la Chica" <carlosdelachica@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel: fix bash completion
Date: Sat, 16 Feb 2019 17:10:11 +0000
Message-ID: <55909.patch.d237a8f4e6d0@nixpkgs.nixlore.dev>
In-Reply-To: <55909@nixpkgs.nixlore.dev>
References: <55909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55909/commits/d237a8f4e6d06233c86f8a55750a398ba7591e35
X-GitHub-Login: CarlosMChica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index 75ab82a0ac62..32d35f1421c8 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -245,6 +245,7 @@ stdenv.mkDerivation rec {
     scripts/generate_bash_completion.sh \
         --bazel=./output/bazel \
         --output=output/bazel-complete.bash \
+        --prepend=scripts/bazel-complete-header.bash \
         --prepend=scripts/bazel-complete-template.bash
   '';
 
