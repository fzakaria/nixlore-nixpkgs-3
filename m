From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFlutterApplication: do not clobber preFixup
Date: Mon, 21 Dec 2026 10:55:20 +0000
Message-ID: <605436.patch.cead6750ef5f@nixpkgs.nixlore.dev>
In-Reply-To: <605436@nixpkgs.nixlore.dev>
References: <605436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605436/commits/cead6750ef5f2c829347cd42775200ad1fd5c173
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter/build-support/build-flutter-application.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
index aecebcbae218..58283838d164 100644
--- a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -262,7 +262,7 @@ lib.extendMkDerivation {
           else
             extraWrapProgramArgs;
 
-        preFixup = ''
+        preFixup = (universal.preFixup or "") + ''
           extraWrapProgramArgs=("''${gappsWrapperArgs[@]}" "''${extraWrapProgramArgs[@]}")
         '';
       };
