From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Fri, 25 Jan 2019 01:41:34 +0000
Message-ID: <54564.patch.7f077dcdc5a4@nixpkgs.nixlore.dev>
In-Reply-To: <54564@nixpkgs.nixlore.dev>
References: <54564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54564/commits/7f077dcdc5a464a779b1d27411777e0336412618
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/efitools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/efitools/default.nix b/pkgs/tools/security/efitools/default.nix
index 1d983cb8599a..692e014203e0 100644
--- a/pkgs/tools/security/efitools/default.nix
+++ b/pkgs/tools/security/efitools/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     sed -i -e 's#/usr/lib64/gnuefi#${gnu-efi}/lib/#g' Make.rules
     sed -i -e 's#$(DESTDIR)/usr#$(out)#g' Make.rules
     patchShebangs .
+    # bogus
   '';
 
   meta = with stdenv.lib; {
