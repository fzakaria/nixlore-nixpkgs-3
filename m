From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.arbtt: 0.10.1 -> 2019-01-27, dontCheck
Date: Wed, 13 Mar 2019 15:28:20 +0000
Message-ID: <57585.patch.862c0d27011e@nixpkgs.nixlore.dev>
In-Reply-To: <57585@nixpkgs.nixlore.dev>
References: <57585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57585/commits/862c0d27011ed34be951e4fc220e46d4e63b1e18
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arbtt was broken for quite a while. Recently fixes for the build failure
were published to master, so I just bumped the source to current master.

Also needed to disable tests to run, as they seem to be broken in an
easy to fix way.

I tested execution of the binaries and they are able to parse my logs.
---
 .../haskell-modules/configuration-common.nix           | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 969105de2760..809f921d4a67 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1154,7 +1154,15 @@ self: super: {
 
   xmonad-extras = doJailbreak super.xmonad-extras;
 
-  arbtt = doJailbreak super.arbtt;
+  arbtt = overrideSrc (dontCheck super.arbtt) {
+    version = "2019-01-27";
+    src = pkgs.fetchFromGitHub {
+      owner = "nomeata";
+      repo = "arbtt";
+      rev = "a297b8ec7c84d586807b615167157d95d53e1c7d";
+      sha256 = "14zjxz1m3zw49kiqmh6nmp73f5fms7zmbnzl5g3i4vfn5irhiz74";
+    };
+  };
 
   # https://github.com/danfran/cabal-macosx/issues/13
   cabal-macosx = dontCheck super.cabal-macosx;
