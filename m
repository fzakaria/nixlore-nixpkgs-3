From: "chessai" <chessai1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] add outsputs 'out' and 'dev'
Date: Sat, 17 Nov 2018 16:43:59 +0000
Message-ID: <50513.patch.2517ca5488e8@nixpkgs.nixlore.dev>
In-Reply-To: <50513@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513/commits/2517ca5488e83f83178ad964c3bf88b97b6d741d
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openconnect_pa/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/openconnect_pa/default.nix b/pkgs/tools/networking/openconnect_pa/default.nix
index 5b74614cb31d..4fbae644f18d 100644
--- a/pkgs/tools/networking/openconnect_pa/default.nix
+++ b/pkgs/tools/networking/openconnect_pa/default.nix
@@ -8,6 +8,8 @@ let
 in stdenv.mkDerivation {
   inherit name;
 
+  outputs = [ "out" "dev" ];
+
   src = fetchFromGitHub {
     owner = "dlenski";
     repo = "openconnect";
