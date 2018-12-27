From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wget: --disable-xattr to work around CVE-2018-20483
Date: Thu, 27 Dec 2018 16:03:45 +0000
Message-ID: <52979.patch.b2b5da8ead95@nixpkgs.nixlore.dev>
In-Reply-To: <52979@nixpkgs.nixlore.dev>
References: <52979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52979/commits/b2b5da8ead9508cb91f82a8c14d664569c4060f9
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wget/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/wget/default.nix b/pkgs/tools/networking/wget/default.nix
index 0bd99c635961..da655f1dbaa0 100644
--- a/pkgs/tools/networking/wget/default.nix
+++ b/pkgs/tools/networking/wget/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
     ++ stdenv.lib.optional stdenv.isDarwin perl;
 
   configureFlags = [
+    (stdenv.lib.enableFeature false "xattr")  # CVE-2018-20483 fixed in 1.20.1
     (stdenv.lib.withFeatureAs (openssl != null) "ssl" "openssl")
   ];
 
