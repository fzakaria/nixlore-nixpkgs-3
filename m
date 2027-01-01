From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] bash: provide locale for Darwin glob tests
Date: Fri, 01 Jan 2027 19:36:02 +0000
Message-ID: <610257.patch.48f462c29499@nixpkgs.nixlore.dev>
In-Reply-To: <610257@nixpkgs.nixlore.dev>
References: <610257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610257/commits/48f462c29499bdcc0a013935b713fccd36b93203
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/shells/bash/5.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 4fbfb43a4eda..98e56c87d062 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -11,6 +11,7 @@
   coreutils,
   libredirect,
   glibcLocales,
+  locale,
   gnused,
 
   interactive ? true,
@@ -191,7 +192,7 @@ lib.warnIf (withDocs != null)
         nativeCheckInputs = attrs.nativeCheckInputs or [ ] ++ [
           util-linuxMinimal
           libredirect.hook
-          glibcLocales
+          (if stdenv.buildPlatform.isDarwin then locale else glibcLocales)
           gnused
         ];
 
@@ -240,6 +241,9 @@ lib.warnIf (withDocs != null)
             mkdir "$HOME/etc"
             echo 'root:x:0:0:root:/root:/bin/sh' > "$HOME/etc/passwd"
             NIX_REDIRECTS+=":/etc=$HOME/etc"
+
+            # libredirect takes the first match, so this must precede /usr.
+            NIX_REDIRECTS="/usr/share/locale=$PATH_LOCALE:$NIX_REDIRECTS"
           ''}
 
           disabled_checks=(
