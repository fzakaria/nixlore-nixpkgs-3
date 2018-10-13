From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] security-tool: --prefix instead of --set w/ DYLD_INSERT_LIBRARIES
Date: Sat, 13 Oct 2018 12:32:54 +0000
Message-ID: <48316.patch.2f92f43e26a6@nixpkgs.nixlore.dev>
In-Reply-To: <48316@nixpkgs.nixlore.dev>
References: <48316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48316/commits/2f92f43e26a6cb24e521b177f7e259bf83085cfc
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/security-tool/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/security-tool/default.nix b/pkgs/os-specific/darwin/security-tool/default.nix
index f161a7a88e17..d86e4384f0ab 100644
--- a/pkgs/os-specific/darwin/security-tool/default.nix
+++ b/pkgs/os-specific/darwin/security-tool/default.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
   ];
 
   postInstall = ''
-    wrapProgram $out/bin/security --set DYLD_INSERT_LIBRARIES /usr/lib/libsqlite3.dylib
+    wrapProgram $out/bin/security --prefix DYLD_INSERT_LIBRARIES : /usr/lib/libsqlite3.dylib
   '';
 
   meta = with stdenv.lib; {
