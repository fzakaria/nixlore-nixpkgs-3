From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trustedqsl: convert trustedqsl alias to throw
Date: Tue, 22 Dec 2026 01:13:17 +0000
Message-ID: <605796.patch.86182fa3c2fa@nixpkgs.nixlore.dev>
In-Reply-To: <605796@nixpkgs.nixlore.dev>
References: <605796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605796/commits/86182fa3c2fa69a07081f29d29d6941220a61b80
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix      | 1 +
 pkgs/top-level/all-packages.nix | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cf3299c6cfef..1e877f26fb16 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2924,6 +2924,7 @@ mapAliases {
   trilium-next-server = trilium-server; # Added 2025-08-30
   trojita = throw "'trojita' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
   trust-dns = throw "'trust-dns' has been renamed to/replaced by 'hickory-dns'"; # Converted to throw 2025-10-27
+  trustedqsl = throw "'trustedqsl' has been renamed to/replaced by 'tqsl'"; # Converted to throw 2026-12-21
   ttf_bitstream_vera = throw "'ttf_bitstream_vera' has been renamed to 'ttf-bitstream-vera'"; # Added 2026-09-29
   tuatara = throw "'tuatara' has been removed because it relied on Zig 0.13"; # Added 2026-11-18
   turses = throw "'turses' has been removed because it was archived upstream on 2025-01-11"; # Added 2026-10-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a82362873bd6..dde770446469 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8410,8 +8410,6 @@ with pkgs;
 
   tlp = callPackage ../tools/misc/tlp { };
 
-  trustedqsl = tqsl; # Alias added 2019-02-10
-
   tinywl = callPackage ../applications/window-managers/tinywl {
     wlroots = wlroots_0_20;
   };
