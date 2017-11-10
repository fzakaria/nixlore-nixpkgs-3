From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] language-c: add hack to deal with _Float128 in glibc
Date: Fri, 10 Nov 2017 19:36:30 +0000
Message-ID: <31498.patch.50283521dbec@nixpkgs.nixlore.dev>
In-Reply-To: <31498@nixpkgs.nixlore.dev>
References: <31498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31498/commits/50283521dbec917099d75d6c2e64ee0dec03d409
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #31411
---
 .../haskell-modules/configuration-common.nix        | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f7df3ec31581..564c67cda44a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -978,4 +978,17 @@ self: super: {
 
   # missing dependencies: Glob >=0.7.14 && <0.8, data-fix ==0.0.4
   stack2nix = doJailbreak super.stack2nix;
+
+  # https://github.com/visq/language-c/issues/39
+  # tests are not present in hackage release, so they need to be disabled
+  # if you hit this assert you should check for a fix upstream
+  language-c = dontCheck (overrideCabal super.language-c (drv: assert (drv.version == "0.6.1"); {
+    doCheck = false;
+    src = pkgs.fetchFromGitHub {
+      owner = "corngood";
+      repo = "language-c";
+      rev = "667b019de90f6642b403eb30ce1fe7002b84a01d";
+      sha256 = "19hhihv6ngks7n0pks65713k7xfk9whsd2w483y50kdw42qyqvv7";
+    };
+  }));
 }
