From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] bash: enable tests.withChecks on darwin
Date: Fri, 01 Jan 2027 19:36:03 +0000
Message-ID: <610257.patch.41df4f8a9bd8@nixpkgs.nixlore.dev>
In-Reply-To: <610257@nixpkgs.nixlore.dev>
References: <610257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610257/commits/41df4f8a9bd8847bd4bd326d678b6c4865b199de
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/shells/bash/5.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 98e56c87d062..e9053c468590 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -196,11 +196,6 @@ lib.warnIf (withDocs != null)
           gnused
         ];
 
-        meta = attrs.meta // {
-          # Ignore Darwin for now, because the tests fail in many more ways than on Linux
-          broken = attrs.meta.broken or false || stdenv.buildPlatform.isDarwin;
-        };
-
         patches = attrs.patches or [ ] ++ [
           (fetchpatch {
             name = "report-test-failures.patch";
