From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ragel*: enable structuredAttrs
Date: Fri, 04 Dec 2026 18:33:20 +0000
Message-ID: <597600.patch.fefe5be4e310@nixpkgs.nixlore.dev>
In-Reply-To: <597600@nixpkgs.nixlore.dev>
References: <597600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597600/commits/fefe5be4e3103e1320a075fbd28c2265788b98da
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/ragel/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/parsing/ragel/default.nix b/pkgs/development/tools/parsing/ragel/default.nix
index 671c91b0a6d3..7cf69b122e58 100644
--- a/pkgs/development/tools/parsing/ragel/default.nix
+++ b/pkgs/development/tools/parsing/ragel/default.nix
@@ -46,6 +46,8 @@ let
 
       enableParallelBuilding = true;
 
+      __structuredAttrs = true;
+
       meta = {
         homepage = "https://www.colm.net/open-source/ragel/";
         description = "State machine compiler";
