From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brightnessctl: fix permissions
Date: Mon, 18 Jun 2018 10:08:09 +0000
Message-ID: <42157.patch.450db02db1d2@nixpkgs.nixlore.dev>
In-Reply-To: <42157@nixpkgs.nixlore.dev>
References: <42157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42157/commits/450db02db1d22bb4b825fa155d2b62acd36eb51f
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/brightnessctl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/brightnessctl/default.nix b/pkgs/misc/brightnessctl/default.nix
index ef53dc1446b8..69fa10d74fe6 100644
--- a/pkgs/misc/brightnessctl/default.nix
+++ b/pkgs/misc/brightnessctl/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "0amxhcikcgj04z81272kz35m5h5q4jx9x7v71h8yl1rv4b2lzh7z";
   };
 
-  makeFlags = "MODE=0 PREFIX=/ DESTDIR=$(out)";
+  makeFlags = "MODE=0755 PREFIX=/ DESTDIR=$(out)";
 
   patchPhase = ''
     substituteInPlace 90-brightnessctl.rules --replace /bin/ ${coreutils}/bin/
