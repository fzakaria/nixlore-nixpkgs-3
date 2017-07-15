From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] Link function docs to their sourcec
Date: Sat, 15 Jul 2017 03:18:29 +0000
Message-ID: <27394.patch.d2ae9a5d4931@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/d2ae9a5d493151f4203c6c506e9599ed55fb5d14
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/doc/default.nix b/doc/default.nix
index b531bf2d05ec..59bd03e5a378 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -1,4 +1,14 @@
 let
+  rootDir = toString ./..;
+  commitHash = lib.sources.commitIdFromGitRepo ./../.git;
+
+  mkGithubLink = file: line:
+    let
+      filePath = lib.strings.removePrefix "${rootDir}/" file;
+      rootUrl = "https://github.com/NixOS/nixpkgs/blob/";
+      ghUrl = "${rootUrl}${commitHash}/${filePath}#L${toString line}";
+    in "<link xlink:href=\"${ghUrl}\">${filePath}:${toString line}</link>";
+
   pkgs = import ./.. { };
   lib = pkgs.lib;
   sources = lib.sourceFilesBySuffices ./. [".xml"];
@@ -31,7 +41,7 @@ let
       <section>
         <title>${name}</title>
         ${typeDocbook}
-        <para>${pos.file}:${toString pos.line}</para>
+        <para>${mkGithubLink pos.file pos.line}</para>
 
 
         <para>${description}</para>
