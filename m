From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] prometheus-dnssec-exporter: 0-unstable-2023-03-05 -> 0.2.0
Date: Thu, 31 Dec 2026 08:25:09 +0000
Message-ID: <609743.patch.ed3847974d66@nixpkgs.nixlore.dev>
In-Reply-To: <609743@nixpkgs.nixlore.dev>
References: <609743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609743/commits/ed3847974d66f6e3f9d61ba12a493d61c0d820ed
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231082509.6tdbTZ_vwZaK0oJSm-fFVVuR-hnjzWdUgUX9AXgXFSM@z>

---
 .../pr/prometheus-dnssec-exporter/package.nix        | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix b/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
index a351eec0dba4..03f79f6be3b7 100644
--- a/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
@@ -3,18 +3,18 @@
   buildGoModule,
   fetchFromGitHub,
 }:
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "prometheus-dnssec-exporter";
-  version = "0-unstable-2023-03-05";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "chrj";
     repo = "prometheus-dnssec-exporter";
-    rev = "b638685ed8d5919a88b45e85b3aec702f0fcc393";
-    hash = "sha256-SGoQKSgTRfSyA65xEZ9P7Z956sLMhB88h3HaXmFywiQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gAZYhkIQFUrYQ4O0TYaoaoOAX1nlAvBazFrzX4fJKZI=";
   };
 
-  vendorHash = "sha256-u7X8v7h1aL8B1el4jFzGRKHvnaK+Rz0OCitaC6xgyjw=";
+  vendorHash = "sha256-i5q8S29gkIdrf5EqGkZEYYEvG27hKAu2ydGbtwxUH7o=";
 
   meta = {
     homepage = "https://github.com/chrj/prometheus-dnssec-exporter";
@@ -22,4 +22,4 @@ buildGoModule {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ swendel ];
   };
-}
+})
