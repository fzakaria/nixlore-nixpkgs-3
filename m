From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] termonad: fix pcre dependency
Date: Wed, 09 Oct 2019 06:37:14 +0000
Message-ID: <70833.patch.4724782304ce@nixpkgs.nixlore.dev>
In-Reply-To: <70833@nixpkgs.nixlore.dev>
References: <70833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70833/commits/4724782304cef5556c7cfc32c5f01f36f4e66a2b
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4f5e67f1855a..4319c38dbfff 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1250,4 +1250,6 @@ self: super: {
     postFetch = "sed -i -e s,gtk.cabal-renamed,gtk.cabal, $out";
   });
 
+  termonad = super.termonad.override { libpcre2 = pkgs.pcre2; };
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
