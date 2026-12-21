From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFlutterApplication: do not clobber preFixup
Date: Mon, 21 Dec 2026 10:55:20 +0000
Message-ID: <605436.patch.c4b2ff86ea2b@nixpkgs.nixlore.dev>
In-Reply-To: <605436@nixpkgs.nixlore.dev>
References: <605436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605436/commits/c4b2ff86ea2b77068a496c6f47901724a1d346d4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter/build-support/build-flutter-application.nix        | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
index aecebcbae218..576d99564d49 100644
--- a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -51,6 +51,7 @@ lib.extendMkDerivation {
       targetFlutterPlatform ? "linux",
       extraWrapProgramArgs ? [ ],
       flutterMode ? null,
+      preFixup ? "",
       ...
     }:
     let
@@ -262,7 +263,7 @@ lib.extendMkDerivation {
           else
             extraWrapProgramArgs;
 
-        preFixup = ''
+        preFixup = args.preFixup + ''
           extraWrapProgramArgs=("''${gappsWrapperArgs[@]}" "''${extraWrapProgramArgs[@]}")
         '';
       };
