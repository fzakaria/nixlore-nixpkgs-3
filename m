From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] mkGoDerivation: install LICENSE file
Date: Sun, 13 Dec 2026 23:22:54 +0000
Message-ID: <602114.patch.47ac9d6e7f51@nixpkgs.nixlore.dev>
In-Reply-To: <602114@nixpkgs.nixlore.dev>
References: <602114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602114/commits/47ac9d6e7f510befb821cd5b97d597349f86f361
X-GitHub-Login: lepinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/development/compilers/go/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index 50449a581429..f8774eeb5f52 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -167,7 +167,7 @@ lib.extendMkDerivation {
       installPhase = ''
         runHook preInstall
         mkdir -p $out/share/go
-        cp -a bin pkg src lib misc api doc go.env VERSION $out/share/go
+        cp -a bin pkg src lib misc api doc go.env VERSION LICENSE $out/share/go
         mkdir -p $out/bin
         ln -s $out/share/go/bin/* $out/bin
         runHook postInstall
