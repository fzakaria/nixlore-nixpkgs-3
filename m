From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ragel*: enable strictDeps
Date: Fri, 04 Dec 2026 18:33:19 +0000
Message-ID: <597600.patch.95985200cd47@nixpkgs.nixlore.dev>
In-Reply-To: <597600@nixpkgs.nixlore.dev>
References: <597600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597600/commits/95985200cd47986ff97f7d01e11e7a57ca7f176d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/ragel/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/ragel/default.nix b/pkgs/development/tools/parsing/ragel/default.nix
index 6cd1841407c7..671c91b0a6d3 100644
--- a/pkgs/development/tools/parsing/ragel/default.nix
+++ b/pkgs/development/tools/parsing/ragel/default.nix
@@ -26,12 +26,14 @@ let
         inherit hash;
       };
 
-      buildInputs = lib.optionals build-manual [
+      nativeBuildInputs = lib.optionals build-manual [
         fig2dev
         ghostscript
         texliveSmall
       ];
 
+      strictDeps = true;
+
       preConfigure = lib.optionalString build-manual ''
         sed -i "s/build_manual=no/build_manual=yes/g" DIST
       '';
