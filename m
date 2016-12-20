From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zerotierone: gzip -9 -> gzip -9n
Date: Tue, 20 Dec 2016 14:36:50 +0000
Message-ID: <21306.patch.8246a845b430@nixpkgs.nixlore.dev>
In-Reply-To: <21306@nixpkgs.nixlore.dev>
References: <21306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21306/commits/8246a845b43035b8715c7c2bf4a7341805eee00e
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that it does not seem to make a difference to `nix-build --check`.
---
 pkgs/tools/networking/zerotierone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
index ba41fcdd687a..d97a60497452 100644
--- a/pkgs/tools/networking/zerotierone/default.nix
+++ b/pkgs/tools/networking/zerotierone/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
     mkdir -p $man/share/man/man8
     for cmd in zerotier-one.8 zerotier-cli.1 zerotier-idtool.1; do
-      cat doc/$cmd | gzip -9 > $man/share/man/man8/$cmd.gz
+      cat doc/$cmd | gzip -9n > $man/share/man/man8/$cmd.gz
     done
   '';
 
