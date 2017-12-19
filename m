From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/38] haskell-blaze-markup: jailbreak to fix build with QuickCheck 2.10+
Date: Tue, 19 Dec 2017 16:29:32 +0000
Message-ID: <32854.patch.914d1aa19b50@nixpkgs.nixlore.dev>
In-Reply-To: <32854@nixpkgs.nixlore.dev>
References: <32854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32854/commits/914d1aa19b504b0e94bddfa4327f1855abd1b26b
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 721596f6c576..8d97bfeecd2b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -977,8 +977,10 @@ self: super: {
   scalendar = markBroken super.scalendar;
   SCalendar = markBroken super.SCalendar;
 
-  # Needs QuickCheck >=2.4 && <2.10, which we don't have.
+  # Needs QuickCheck <2.10, which we don't have.
   edit-distance = doJailbreak super.edit-distance;
+  attoparsec = doJailbreak super.attoparsec;
+  blaze-markup = doJailbreak super.blaze-markup;
 
   # Needs tasty-quickcheck ==0.8.*, which we don't have.
   cryptohash-sha256 = doJailbreak super.cryptohash-sha256;
