From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fixed luabitop on darwin
Date: Thu, 22 Oct 2015 19:24:31 +0000
Message-ID: <10550.patch.445ad28d8f56@nixpkgs.nixlore.dev>
In-Reply-To: <10550@nixpkgs.nixlore.dev>
References: <10550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10550/commits/445ad28d8f56aecde723a5e077e8c3f8bc8751cd
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index e4267fb4f319..e3e7cfb0f415 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -34,6 +34,8 @@ let
       sha256 = "16fffbrgfcw40kskh2bn9q7m3gajffwd2f35rafynlnd7llwj1qj";
     };
 
+    patchPhase = stdenv.lib.optionalString stdenv.isDarwin "sed -i 's/MACOSX_DEPLOYMENT_TARGET=10.4/MACOSX_DEPLOYMENT_TARGET=10.5/' Makefile";
+
     buildFlags = stdenv.lib.optionalString stdenv.isDarwin "macosx";
 
     preBuild = ''
