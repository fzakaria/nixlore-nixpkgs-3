From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/69] nodePackages: meguca: 1.0.5 -> 1.0.7
Date: Mon, 02 Jul 2018 21:58:06 +0000
Message-ID: <42887.patch.8ca6c4d47df5@nixpkgs.nixlore.dev>
In-Reply-To: <42887@nixpkgs.nixlore.dev>
References: <42887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42887/commits/8ca6c4d47df556c1cab2248d56236f83d4cd88cc
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages-v6.nix        | 68 +++++++++++++++++++
 .../node-packages/node-packages-v8.nix        | 16 +++++
 2 files changed, 84 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
index aa31c6b141bd..8aaa7a4d8317 100644
--- a/pkgs/development/node-packages/node-packages-v6.nix
+++ b/pkgs/development/node-packages/node-packages-v6.nix
@@ -24324,6 +24324,7 @@ let
         sha1 = "935d240cdfe0f5805307fdfe967d88942a2cbcf0";
       };
     };
+<<<<<<< HEAD
     "serve-handler-3.2.1" = {
       name = "serve-handler";
       packageName = "serve-handler";
@@ -24331,6 +24332,15 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/serve-handler/-/serve-handler-3.2.1.tgz";
         sha512 = "4UYBO6zH61m5YUD54lJ1A8POOPmOOhBdNXJgy5/plzoOBcIluUJgmsayeI4af+QeUNPa5G5e609ycWTpJmKo2Q==";
+=======
+    "serve-handler-3.1.1" = {
+      name = "serve-handler";
+      packageName = "serve-handler";
+      version = "3.1.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/serve-handler/-/serve-handler-3.1.1.tgz";
+        sha512 = "32qab4isx4xhvmqqllr6i3n69zgdzjqyff5wdll8d5wj6mv6v24vx1hbqx7hk0v35jnj4s896fi8cnrbcc85mf4z8xmhpbs2p9nrhp8";
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
       };
     };
     "serve-index-1.7.3" = {
@@ -28422,7 +28432,11 @@ let
       version = "2.0.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/unordered-set/-/unordered-set-2.0.1.tgz";
+<<<<<<< HEAD
         sha512 = "eUmNTPzdx+q/WvOHW0bgGYLWvWHNT3PTKEQLg0MAQhc0AHASHVHoP/9YytYd4RBVariqno/mEUhVZN98CmD7bg==";
+=======
+        sha512 = "1pgnq0agkgn8ma827k8z7map1m5a4713pbcln7z7zl5278jf00385s2011q62s4539p6kydc6yxd0hrw135p1zkbazymiyxzi68sjbr";
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
       };
     };
     "unorm-1.4.1" = {
@@ -29353,7 +29367,11 @@ let
       version = "3.8.2";
       src = fetchurl {
         url = "https://registry.npmjs.org/vscode-languageserver-types/-/vscode-languageserver-types-3.8.2.tgz";
+<<<<<<< HEAD
         sha512 = "2RMkyt1O1czGPCnkjKZWSio2D8oh3XlQ4zi4W2xL8q2Dvi4hB3/DEt+wYyzo4hmE2ZFP0RB8PXyzHyed7p1hbw==";
+=======
+        sha512 = "1pn37gfklkizcvw7my11lagj7cq86g2x0n67c6z2b1py1r15sz87bgj9dn5pf1qwd87kp91r87kcajaask8rr197k3crmafvp5284yr";
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
       };
     };
     "vscode-uri-1.0.3" = {
@@ -33009,6 +33027,11 @@ in
           })
           sources."pump-1.0.3"
           sources."random-access-memory-3.0.0"
+<<<<<<< HEAD
+=======
+          sources."unordered-set-2.0.1"
+          sources."varint-5.0.0"
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
         ];
       })
       sources."dat-registry-4.0.0"
@@ -36249,8 +36272,18 @@ in
       sources."type-detect-4.0.8"
       sources."typescript-2.8.3"
       sources."vscode-jsonrpc-3.6.2"
+<<<<<<< HEAD
       sources."vscode-languageserver-4.2.1"
       sources."vscode-languageserver-protocol-3.8.1"
+=======
+      (sources."vscode-languageserver-3.5.1" // {
+        dependencies = [
+          sources."vscode-jsonrpc-3.5.0"
+          sources."vscode-languageserver-types-3.5.0"
+        ];
+      })
+      sources."vscode-languageserver-protocol-3.5.1"
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
       sources."vscode-languageserver-types-3.8.2"
       sources."vscode-uri-1.0.5"
       sources."wrappy-1.0.2"
@@ -39291,6 +39324,7 @@ in
   meguca = nodeEnv.buildNodePackage {
     name = "meguca";
     packageName = "meguca";
+<<<<<<< HEAD
 <<<<<<< HEAD
     version = "1.0.8";
     src = fetchurl {
@@ -39302,6 +39336,12 @@ in
       url = "https://registry.npmjs.org/meguca/-/meguca-1.0.5.tgz";
       sha512 = "0lilvxbsrwlmavh8g991m709w8p58h6rcq63izh7l6lsindvbq2w5lrk19ifb8ynqycfyhc7kh67yvkfw42p44i48skk316vjz9k8ry";
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+    version = "1.0.7";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/meguca/-/meguca-1.0.7.tgz";
+      sha512 = "0wj7z2361ijiw98jp6x7xa5z3nn2fk2q1w8bgcw7j4fdw6fyp4hidfkqrcs5zkg7mribwfz22nyh6l08gv04b6r8srqjkrxy9b9ff6y";
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
     };
     dependencies = [
       (sources."@gulp-sourcemaps/identity-map-1.0.2" // {
@@ -44619,12 +44659,15 @@ in
   serve = nodeEnv.buildNodePackage {
     name = "serve";
     packageName = "serve";
+<<<<<<< HEAD
 <<<<<<< HEAD
     version = "9.1.0";
     src = fetchurl {
       url = "https://registry.npmjs.org/serve/-/serve-9.1.0.tgz";
       sha512 = "6PXXiYbBz4IN0JZUY6GsEmOfb5EA64vXkldffYf9O4xbL+oRVQN4Gdhqpi5Kjpw5tlQP9z1mKhGh4Ysk4y2TUw==";
 =======
+=======
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
 <<<<<<< HEAD
     version = "8.1.1";
     src = fetchurl {
@@ -44636,13 +44679,25 @@ in
       url = "https://registry.npmjs.org/serve/-/serve-8.1.2.tgz";
       sha512 = "1n065fkglc79qiaj96c6aiz3rcmc8fw6vv58xpq4fw8k4cawyzpryhmpxa5433j2b0ska9jw66z4rpcbf8nq633y04wsg7xf01fzvm1";
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+<<<<<<< HEAD
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+=======
+    version = "8.1.3";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/serve/-/serve-8.1.3.tgz";
+      sha512 = "0cxicqbyqwpvfdsskdggc87mj4y789fv0b469dz3ynl8897dhwwwcc1p5f219c9wha1gxpx9qw61qlgpzk66kffrngvil054fv3laif";
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
     };
     dependencies = [
       sources."@zeit/schemas-1.2.0"
       sources."ajv-6.5.1"
+<<<<<<< HEAD
       sources."ansi-align-2.0.0"
       sources."ansi-regex-3.0.0"
+=======
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
       sources."ansi-styles-3.2.1"
       sources."arch-2.1.1"
       sources."arg-2.0.0"
@@ -44678,11 +44733,16 @@ in
       sources."glob-slasher-1.0.1"
       sources."has-flag-3.0.0"
       sources."ini-1.3.5"
+<<<<<<< HEAD
       sources."is-fullwidth-code-point-2.0.0"
       sources."is-stream-1.1.0"
       sources."isexe-2.0.0"
       sources."json-schema-traverse-0.4.1"
       sources."lodash-4.17.10"
+=======
+      sources."json-schema-traverse-0.4.1"
+      sources."lodash-2.4.2"
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
       sources."lodash._objecttypes-2.4.1"
       sources."lodash.isobject-2.4.1"
       sources."lru-cache-4.1.3"
@@ -44701,6 +44761,7 @@ in
       sources."registry-auth-token-3.3.2"
       sources."registry-url-3.1.0"
       sources."safe-buffer-5.1.2"
+<<<<<<< HEAD
       sources."serve-handler-3.2.1"
       sources."shebang-command-1.2.0"
       sources."shebang-regex-1.0.0"
@@ -44708,6 +44769,13 @@ in
       sources."string-width-2.1.1"
       sources."strip-ansi-4.0.0"
       sources."strip-eof-1.0.0"
+=======
+      (sources."serve-handler-3.1.1" // {
+        dependencies = [
+          sources."punycode-1.4.1"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
       sources."strip-json-comments-2.0.1"
       sources."supports-color-5.4.0"
       sources."term-size-1.2.0"
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix
index 813221e8ad70..f85a62492a20 100644
--- a/pkgs/development/node-packages/node-packages-v8.nix
+++ b/pkgs/development/node-packages/node-packages-v8.nix
@@ -7355,7 +7355,11 @@ let
       version = "2.0.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/unordered-set/-/unordered-set-2.0.1.tgz";
+<<<<<<< HEAD
         sha512 = "eUmNTPzdx+q/WvOHW0bgGYLWvWHNT3PTKEQLg0MAQhc0AHASHVHoP/9YytYd4RBVariqno/mEUhVZN98CmD7bg==";
+=======
+        sha512 = "1pgnq0agkgn8ma827k8z7map1m5a4713pbcln7z7zl5278jf00385s2011q62s4539p6kydc6yxd0hrw135p1zkbazymiyxzi68sjbr";
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
       };
     };
     "unpipe-1.0.0" = {
@@ -8116,6 +8120,11 @@ in
           })
           sources."pump-1.0.3"
           sources."random-access-memory-3.0.0"
+<<<<<<< HEAD
+=======
+          sources."unordered-set-2.0.1"
+          sources."varint-5.0.0"
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
         ];
       })
       sources."dat-registry-4.0.0"
@@ -8811,10 +8820,17 @@ in
   pnpm = nodeEnv.buildNodePackage {
     name = "pnpm";
     packageName = "pnpm";
+<<<<<<< HEAD
     version = "2.7.0";
     src = fetchurl {
       url = "https://registry.npmjs.org/pnpm/-/pnpm-2.7.0.tgz";
       sha1 = "cfaf3889c04125abfa20117358d7bcec72902faf";
+=======
+    version = "2.4.0";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/pnpm/-/pnpm-2.4.0.tgz";
+      sha1 = "54c27537e831f91d5afe63320a5aa2df597efe84";
+>>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
     };
     buildInputs = globalBuildInputs;
     meta = {
