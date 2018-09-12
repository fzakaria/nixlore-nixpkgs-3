From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] bitcoin-abc: mark broken on darwin
Date: Wed, 12 Sep 2018 20:53:35 +0000
Message-ID: <46584.patch.cf9d1a6d3043@nixpkgs.nixlore.dev>
In-Reply-To: <46584@nixpkgs.nixlore.dev>
References: <46584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46584/commits/cf9d1a6d3043c46c75c2eb60c4627cb77b595bcc
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last successful build https://hydra.nixos.org/build/74552872.

/cc ZHF #45961
---
 pkgs/applications/altcoins/bitcoin-abc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/altcoins/bitcoin-abc.nix b/pkgs/applications/altcoins/bitcoin-abc.nix
index bd365e167304..1e11f0eefc4b 100644
--- a/pkgs/applications/altcoins/bitcoin-abc.nix
+++ b/pkgs/applications/altcoins/bitcoin-abc.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
     homepage = https://bitcoinabc.org/;
     maintainers = with maintainers; [ lassulus ];
     license = licenses.mit;
+    broken = stdenv.isDarwin;
     platforms = platforms.unix;
   };
 }
