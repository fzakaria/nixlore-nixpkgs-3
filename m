From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/38] haskell-edit-distance: jailbreak to fix build with QuickCheck 2.10+
Date: Tue, 19 Dec 2017 16:29:28 +0000
Message-ID: <32854.patch.2a742f6aef61@nixpkgs.nixlore.dev>
In-Reply-To: <32854@nixpkgs.nixlore.dev>
References: <32854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32854/commits/2a742f6aef61cee7397bffaead3eb5448db610f4
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ee93a4063409..50285f5c7691 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -978,4 +978,7 @@ self: super: {
   scalendar = markBroken super.scalendar;
   SCalendar = markBroken super.SCalendar;
 
+  # Needs QuickCheck >=2.4 && <2.10, which we don't have.
+  edit-distance = doJailbreak super.edit-distance;
+
 }
