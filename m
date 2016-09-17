From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages/pontarius-xmpp: dontCheck
Date: Sat, 17 Sep 2016 17:50:54 +0000
Message-ID: <18701.patch.bfc710b0f507@nixpkgs.nixlore.dev>
In-Reply-To: <18701@nixpkgs.nixlore.dev>
References: <18701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18701/commits/bfc710b0f5072b8934bf7605d5da5233e9c000d4
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 924b586414ff..179cfd842d52 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -991,4 +991,7 @@ self: super: {
     librarySystemDepends = (drv.librarySystemDepends or []) ++ [pkgs.gmp];
   });
 
+  # https://github.com/pontarius/pontarius-xmpp/issues/105
+  pontarius-xmpp = dontCheck super.pontarius-xmpp;
+
 }
