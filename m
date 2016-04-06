From: "obadz" <dav-github@odav.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.dnssd: override the dns_sd dependency to point to avahi built with the right flags.
Date: Wed, 06 Apr 2016 21:09:16 +0000
Message-ID: <14503.patch.8c2e8ec13ce7@nixpkgs.nixlore.dev>
In-Reply-To: <14503@nixpkgs.nixlore.dev>
References: <14503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14503/commits/8c2e8ec13ce717ff83eeb7992068f30dab7ff685
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #14502
---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ba48becf5747..8f3c2ad1a6f8 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -960,4 +960,10 @@ self: super: {
     hint = self.hint_0_4_3;
   };
 
+  # Looks like Avahi provides the missing library
+  dnssd = super.dnssd.override {
+    dns_sd = pkgs.avahi.override {
+      withLibdnssdCompat = true;
+    };
+  };
 }
