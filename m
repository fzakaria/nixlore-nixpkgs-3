From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] televsion: fixes path to manpage
Date: Sat, 26 Dec 2026 11:31:08 +0000
Message-ID: <607607.patch.269d1c39de16@nixpkgs.nixlore.dev>
In-Reply-To: <607607@nixpkgs.nixlore.dev>
References: <607607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607607/commits/269d1c39de16af0603baae3c5d415ec93883a1c3
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/television/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
index 18f26378ceb2..82bedd047282 100644
--- a/pkgs/by-name/te/television/package.nix
+++ b/pkgs/by-name/te/television/package.nix
@@ -43,7 +43,7 @@ let
     doCheck = false;
 
     postInstall = ''
-      installManPage target/${stdenv.hostPlatform.rust.cargoShortTarget}/assets/tv.1
+      installManPage target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/assets/tv.1
 
       mkdir -p $out/share
       cp -r cable $out/share/cable
