From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.language-ats: dontCheck
Date: Sun, 20 Oct 2019 14:54:40 +0000
Message-ID: <71444.patch.c4448e314419@nixpkgs.nixlore.dev>
In-Reply-To: <71444@nixpkgs.nixlore.dev>
References: <71444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71444/commits/c4448e31441967d8bf6efc41ad51dcb3027f5a1a
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fa48275d9003..7b9f2e805d15 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1269,4 +1269,7 @@ self: super: {
     });
   });
 
+  # upstream issue: https://github.com/vmchale/atspkg/issues/12
+  language-ats = dontCheck super.language-ats;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
