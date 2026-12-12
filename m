From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] mkGoDerivation: install PATENTS file
Date: Sat, 12 Dec 2026 15:19:14 +0000
Message-ID: <601400.patch.d90075fbe470@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/d90075fbe470058bab9dd5a61c8dfadc246f03ab
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151914.IZUPU7cXBt6SY-q1te0R31R5jXb4bEoEJUrm2rBj2gg@z>

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/development/compilers/go/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index f8774eeb5f52..7c6fe7811be3 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -167,7 +167,7 @@ lib.extendMkDerivation {
       installPhase = ''
         runHook preInstall
         mkdir -p $out/share/go
-        cp -a bin pkg src lib misc api doc go.env VERSION LICENSE $out/share/go
+        cp -a bin pkg src lib misc api doc go.env VERSION LICENSE PATENTS $out/share/go
         mkdir -p $out/bin
         ln -s $out/share/go/bin/* $out/bin
         runHook postInstall
