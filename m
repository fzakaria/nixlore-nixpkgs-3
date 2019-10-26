From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_!fixup_verifpal:_0.2.0_=E2=86=92_0.7.5?=
Date: Sat, 26 Oct 2019 13:37:28 +0000
Message-ID: <72026.patch.f076db75469a@nixpkgs.nixlore.dev>
In-Reply-To: <72026@nixpkgs.nixlore.dev>
References: <72026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72026/commits/f076db75469a29cc6462b51ef68fb66e1bb71520
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/verifpal/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/security/verifpal/default.nix b/pkgs/tools/security/verifpal/default.nix
index bb571819f107..95afb580d4e1 100644
--- a/pkgs/tools/security/verifpal/default.nix
+++ b/pkgs/tools/security/verifpal/default.nix
@@ -23,8 +23,6 @@ buildGoPackage rec {
     sed -e 's|/bin/echo |echo |g' -i Makefile
   '';
 
-  buildFlags = [ "-C" "go/src/${goPackagePath}" "parser" "linux" ];
-
   buildPhase = ''
     make -C go/src/$goPackagePath parser linux
   '';
