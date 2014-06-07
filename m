From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] PPSSPP: add platforms
Date: Sat, 07 Jun 2014 20:30:38 +0000
Message-ID: <2864.patch.6c3cc8bb9553@nixpkgs.nixlore.dev>
In-Reply-To: <2864@nixpkgs.nixlore.dev>
References: <2864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2864/commits/6c3cc8bb9553f92697957da644908bd73fe556c8
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/ppsspp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/emulators/ppsspp/default.nix b/pkgs/misc/emulators/ppsspp/default.nix
index db5e42e37eac..975de0f52701 100644
--- a/pkgs/misc/emulators/ppsspp/default.nix
+++ b/pkgs/misc/emulators/ppsspp/default.nix
@@ -29,5 +29,6 @@ in stdenv.mkDerivation {
     description = "A PSP emulator, the Qt4 version.";
     license = licenses.gpl2Plus;
     maintainers = [ maintainers.fuuzetsu ];
+    platforms = platforms.linux ++ platforms.darwin ++ platforms.cygwin;
   };
 }
\ No newline at end of file
