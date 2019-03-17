From: "dywedir" <dywedir@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: Allow pname attribute
Date: Sun, 17 Mar 2019 12:01:42 +0000
Message-ID: <57787.patch.69386258266b@nixpkgs.nixlore.dev>
In-Reply-To: <57787@nixpkgs.nixlore.dev>
References: <57787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57787/commits/69386258266b278ab3fb2ad065c429aa7ecba2b6
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index b4c18343aad3..b7fdfe61570b 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -1,6 +1,6 @@
 { go, cacert, git, lib, removeReferencesTo, stdenv }:
 
-{ name
+{ name ? "${args'.pname}-${args'.version}"
 , src
 , buildInputs ? []
 , nativeBuildInputs ? []
