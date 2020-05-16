From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go_1_13: stop setting GOPATH
Date: Sat, 16 May 2020 00:27:01 +0000
Message-ID: <87913.patch.469f14ceecf9@nixpkgs.nixlore.dev>
In-Reply-To: <87913@nixpkgs.nixlore.dev>
References: <87913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87913/commits/469f14ceecf94dd13527c9153c25984d674768a7
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a1e13f6140a568b73c1c36bb9ef79d7876ccaae3
---
 pkgs/development/compilers/go/1.13.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.13.nix b/pkgs/development/compilers/go/1.13.nix
index 8fee93cc4abe..57be5672bf64 100644
--- a/pkgs/development/compilers/go/1.13.nix
+++ b/pkgs/development/compilers/go/1.13.nix
@@ -229,8 +229,6 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  setupHook = ./setup-hook.sh;
-
   disallowedReferences = [ goBootstrap ];
 
   meta = with stdenv.lib; {
