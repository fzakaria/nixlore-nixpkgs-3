From: "Travis Whitaker" <pi.boy.travis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel: bash needs to be in buildInputs
Date: Tue, 12 Dec 2017 22:20:20 +0000
Message-ID: <32616.patch.ee39ea4cea4c@nixpkgs.nixlore.dev>
In-Reply-To: <32616@nixpkgs.nixlore.dev>
References: <32616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32616/commits/ee39ea4cea4c7707669fdc9cf8b21d77ad882fd4
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index 41861a6142e5..f3292213f1f4 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [
+    bash
     jdk
   ];
 
