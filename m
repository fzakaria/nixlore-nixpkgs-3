From: "Enno Lohmeier" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brlaser: add supported printer model
Date: Sun, 14 Jul 2019 11:37:03 +0000
Message-ID: <64726.patch.0b30e499a8e5@nixpkgs.nixlore.dev>
In-Reply-To: <64726@nixpkgs.nixlore.dev>
References: <64726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64726/commits/0b30e499a8e52b3c7d6cc545fe3641bc2e17e1bb
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just successfully used the brlaser driver to print a page on my Brother MFC-7440N printer and would like to let others know.
---
 pkgs/misc/cups/drivers/brlaser/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/cups/drivers/brlaser/default.nix b/pkgs/misc/cups/drivers/brlaser/default.nix
index 08cc222e4a5b..6f3c18a179f7 100644
--- a/pkgs/misc/cups/drivers/brlaser/default.nix
+++ b/pkgs/misc/cups/drivers/brlaser/default.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
            Brother DCP-7065DN
            Brother HL-L2300D
            Brother MFC-7360N
+           Brother MFC-7440N (select Brother MFC-7360N in CUPS)
       '';
     homepage = https://github.com/pdewacht/brlaser;
     license = licenses.gpl2;
