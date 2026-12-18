From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.easy-file: fix build
Date: Fri, 18 Dec 2026 18:01:13 +0000
Message-ID: <604331.patch.70ab2c8f9f0a@nixpkgs.nixlore.dev>
In-Reply-To: <604331@nixpkgs.nixlore.dev>
References: <604331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604331/commits/70ab2c8f9f0a75e39e113e7f002487b92ac1e782
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't comment on the usefulness of a function `hasSubDirectories` that
randomly (and knowingly!) returns wrong results depending on the
filesystem.

Happy vibe-coding, I guess.
---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7c118c3bb81f..f2db575c4d9c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2734,6 +2734,15 @@ with haskellLib;
   # Too strict bounds on hspec < 2.11
   fuzzyset_0_2_4 = doJailbreak super.fuzzyset_0_2_4;
 
+  easy-file = overrideCabal (drv: {
+    # Fails a test about `hasSubDirectories`, which returns wrong results depending on the filesystem:
+    # https://github.com/kazu-yamamoto/easy-file/blob/896247e61b25dc3fea348416faa53232db842e7c/System/EasyFile/Missing.hs#L41-L44
+    testFlags = drv.testFlags or [ ] ++ [
+      "-p"
+      "!/hasSubDirectories/"
+    ];
+  }) super.easy-file;
+
   # 2026-04-27 too strict bounds on thread-utils-context < 0.4
   # https://github.com/iand675/hs-opentelemetry/issues/218
   hs-opentelemetry-api = doJailbreak super.hs-opentelemetry-api;
