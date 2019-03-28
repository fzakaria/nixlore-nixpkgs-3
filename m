From: "Vladyslav M" <dywedir@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] buildGoModule: Allow pname attribute (#57787)
Date: Thu, 28 Mar 2019 17:59:46 +0000
Message-ID: <58498.patch.a456b83d4173@nixpkgs.nixlore.dev>
In-Reply-To: <58498@nixpkgs.nixlore.dev>
References: <58498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58498/commits/a456b83d4173d917df2f3b942aebace3572ddf41
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 832eb2559d4a4280a0cc3e539080993e121e8d98)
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
