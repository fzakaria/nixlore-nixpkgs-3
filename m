From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] themix-theme-oomox: use 'makefile' variable
Date: Wed, 06 May 2020 04:52:43 +0000
Message-ID: <87054.patch.ac69badf62db@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/ac69badf62db2a2d48fb8bca227e14c4d311d4b9
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/themix/theme-oomox/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/themix/theme-oomox/default.nix b/pkgs/applications/misc/themix/theme-oomox/default.nix
index 28406fc578fe..4b02b0a11137 100644
--- a/pkgs/applications/misc/themix/theme-oomox/default.nix
+++ b/pkgs/applications/misc/themix/theme-oomox/default.nix
@@ -43,7 +43,9 @@ stdenv.mkDerivation rec {
   # No tests
   doCheck = false; 
 
-  installFlags = [ "-f Makefile_oomox_plugin" "DESTDIR=$(out)" "PREFIX=" ];
+  makefile = "Makefile_oomox_plugin";
+
+  installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
 
   postInstall = ''
     cp -r __pycache__ "$out/opt/oomox/plugins/theme_oomox"/
