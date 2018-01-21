From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-info: build locally
Date: Sun, 21 Jan 2018 13:11:58 +0000
Message-ID: <34103.patch.aa32796a8946@nixpkgs.nixlore.dev>
In-Reply-To: <34103@nixpkgs.nixlore.dev>
References: <34103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34103/commits/aa32796a8946c4015a0069ed943952608ddd9a1d
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/info/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/nix/info/default.nix b/pkgs/tools/nix/info/default.nix
index e60c4eecbaf6..cfdef4dd5613 100644
--- a/pkgs/tools/nix/info/default.nix
+++ b/pkgs/tools/nix/info/default.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation {
     cp ./nix-info $out/bin/nix-info
   '';
 
+  preferLocalBuild = true;
+
   meta = {
     platforms = lib.platforms.all;
   };
