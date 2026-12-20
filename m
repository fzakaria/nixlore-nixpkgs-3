From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook-xsl-{nons,ns}: migrate aliases from all-packages to aliases.nix
Date: Sun, 20 Dec 2026 20:37:49 +0000
Message-ID: <605197.patch.24e0c8c9fe29@nixpkgs.nixlore.dev>
In-Reply-To: <605197@nixpkgs.nixlore.dev>
References: <605197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605197/commits/24e0c8c9fe29f8212153c0465198423d9c0338aa
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix      | 2 ++
 pkgs/top-level/all-packages.nix | 4 ----
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 10e11d7d837e..1522afc2a6ef 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -783,6 +783,8 @@ mapAliases {
   dnscrypt-proxy2 = throw "'dnscrypt-proxy2' has been renamed to/replaced by 'dnscrypt-proxy'"; # Converted to throw 2025-10-27
   dnslink-std-go = throw "'dnslink-std-go' has been removed as it is broken, unmaintained, and upstream archived the project in July 2026"; # Added 2026-09-18
   dnsmon-go = throw "'dnsmon-go' has been removed because upstream archived the project in August 2025."; # Added 2026-09-02
+  docbook_xsl = docbook-xsl-nons; # Added 2026-12-20
+  docbook_xsl_ns = docbook-xsl-ns; # Added 2026-12-20
   docker-distribution = throw "'docker-distribution' has been renamed to/replaced by 'distribution'"; # Converted to throw 2025-10-27
   docker-machine-hyperkit = throw "docker-machine-hyperkit has been removed as it only supported x86_64-darwin"; # Added 2026-07-12
   docker-sync = throw "'docker-sync' has been removed because it was broken and unmaintained"; # Added 2025-08-26
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41539452de06..eb5cdf54e0a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7358,10 +7358,6 @@ with pkgs;
     docbook-xsl-ns
     ;
 
-  # TODO: move this to aliases
-  docbook_xsl = docbook-xsl-nons;
-  docbook_xsl_ns = docbook-xsl-ns;
-
   documentation-highlighter = callPackage ../misc/documentation-highlighter { };
 
   moeli = eduli;
