From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redland: Add warnAlias to aliases
Date: Thu, 24 Dec 2026 20:28:47 +0000
Message-ID: <607025.patch.ba1607cc4671@nixpkgs.nixlore.dev>
In-Reply-To: <607025@nixpkgs.nixlore.dev>
References: <607025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607025/commits/ba1607cc4671155ac06928915e69f8e59cac1a3c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dd0586d42c3f..6cf1b439042c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2516,6 +2516,7 @@ mapAliases {
   redict = throw "'redict' has been removed due to lack of nixpkgs maintenance and a slow upstream development pace. Consider using 'valkey'."; # Added 2025-10-16
   redoc-cli = throw "'redoc-cli' been removed because it has been marked as broken since at least November 2024. Consider using 'redocly' instead."; # Added 2025-10-01
   redocly-cli = throw "'redocly-cli' has been renamed to/replaced by 'redocly'"; # Converted to throw 2025-10-27
+  redland = warnAlias "'redland' has been renamed to 'librdf_redland'" librdf_redland; # Added 2026-12-24
   redpanda = throw "'redpanda' has been renamed to/replaced by 'redpanda-client'"; # Converted to throw 2025-10-27
   redprl = throw "'redprl' has been removed because upstream archived it after development stopped in November 2019. Consider using 'ocamlPackages.cooltt' instead."; # Added 2026-09-02
   redshift = throw "'redshift' has been removed as it is unmaintained and archived upstream, use 'gammastep' instead."; # Added 2026-10-02
