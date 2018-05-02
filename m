From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whois: Fix darwin build
Date: Wed, 02 May 2018 20:09:22 +0000
Message-ID: <39879.patch.8060cd6e7e0e@nixpkgs.nixlore.dev>
In-Reply-To: <39879@nixpkgs.nixlore.dev>
References: <39879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39879/commits/8060cd6e7e0e6e76667704b7ee54a96ffd88ee62
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/whois/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/whois/default.nix b/pkgs/tools/networking/whois/default.nix
index 4a40c3200407..eef9d312acd0 100644
--- a/pkgs/tools/networking/whois/default.nix
+++ b/pkgs/tools/networking/whois/default.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "HAVE_ICONV=1" ];
   buildFlags = [ "whois" ];
+  NIX_LDFLAGS = stdenv.lib.optionals stdenv.isDarwin [ "-L${libiconv}/lib/" "-liconv" ];
 
   installTargets = [ "install-whois" ];
 
