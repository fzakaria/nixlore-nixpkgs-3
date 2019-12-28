From: "Vladimir Serov" <me@cab404.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] micronucleus: fixed darwin build
Date: Sat, 28 Dec 2019 18:15:57 +0000
Message-ID: <76621.patch.8e5b810ac85f@nixpkgs.nixlore.dev>
In-Reply-To: <76621@nixpkgs.nixlore.dev>
References: <76621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76621/commits/8e5b810ac85fd6fbd385016cc43be45462c89707
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/micronucleus/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/micronucleus/default.nix b/pkgs/development/tools/misc/micronucleus/default.nix
index 09384a28b0f7..9fbafebb10c5 100644
--- a/pkgs/development/tools/misc/micronucleus/default.nix
+++ b/pkgs/development/tools/misc/micronucleus/default.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
    };
 
    buildInputs = [ libusb ];
+   makeFlags = stdenv.lib.optionals stdenv.isDarwin [ "CC=cc" ];
 
    installPhase = ''
      mkdir -p $out/bin
