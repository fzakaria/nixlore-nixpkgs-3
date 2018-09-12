From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] bitcoin-classic: mark broken on darwin
Date: Wed, 12 Sep 2018 20:53:36 +0000
Message-ID: <46584.patch.d990bae6ef64@nixpkgs.nixlore.dev>
In-Reply-To: <46584@nixpkgs.nixlore.dev>
References: <46584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46584/commits/d990bae6ef6448aac894c58b601cd6824ba3f2ba
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last successful build https://hydra.nixos.org/build/74552951.

/cc ZHF #45961
---
 pkgs/applications/altcoins/bitcoin-classic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/altcoins/bitcoin-classic.nix b/pkgs/applications/altcoins/bitcoin-classic.nix
index 31c8ed6fc8d0..34faf77e980d 100644
--- a/pkgs/applications/altcoins/bitcoin-classic.nix
+++ b/pkgs/applications/altcoins/bitcoin-classic.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
     homepage = https://bitcoinclassic.com/;
     maintainers = with maintainers; [ jefdaj ];
     license = licenses.mit;
+    broken = stdenv.isDarwin;
     platforms = platforms.unix;
   };
 }
