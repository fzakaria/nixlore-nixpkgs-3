From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/81] docs: Clean up behind the developer
Date: Tue, 03 Sep 2019 17:42:25 +0000
Message-ID: <68020.patch.29ea0bbfc30b@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/29ea0bbfc30be57f3d420219a911076283e9aeec
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A developer that is hacking on the documentation stuff may inadvertantly
have a `out` directory, or `result` symlink that breaks the build.
---
 doc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/default.nix b/doc/default.nix
index 1855e5401f1c..5d4d6959304d 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -11,6 +11,9 @@ in pkgs.stdenv.mkDerivation {
   src = ./.;
 
   postPatch = ''
+    # Ensures we don't have the developer's files in the input.
+    rm -rf ./out
+    rm -f ./doc-support/result
     ln -s ${doc-support} ./doc-support/result
   '';
 
