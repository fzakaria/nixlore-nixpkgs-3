From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] prometheus-dnssec-exporter: modernize
Date: Thu, 31 Dec 2026 08:25:10 +0000
Message-ID: <609743.patch.c55b15a29562@nixpkgs.nixlore.dev>
In-Reply-To: <609743@nixpkgs.nixlore.dev>
References: <609743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609743/commits/c55b15a295628d7451dc2e1103132b5c0a54f09b
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231082510.R9rKYDPB4h6v7euFmAJEetXx0N7RTpTSTxRLgd-BrSw@z>

---
 pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix b/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
index 03f79f6be3b7..063ea2fd0304 100644
--- a/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
@@ -2,10 +2,12 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 buildGoModule (finalAttrs: {
   pname = "prometheus-dnssec-exporter";
   version = "0.2.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "chrj";
@@ -14,12 +16,18 @@ buildGoModule (finalAttrs: {
     hash = "sha256-gAZYhkIQFUrYQ4O0TYaoaoOAX1nlAvBazFrzX4fJKZI=";
   };
 
+  ldflags = [ "-s" ];
+
   vendorHash = "sha256-i5q8S29gkIdrf5EqGkZEYYEvG27hKAu2ydGbtwxUH7o=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    homepage = "https://github.com/chrj/prometheus-dnssec-exporter";
     description = "DNSSEC Exporter for Prometheus";
+    homepage = "https://github.com/chrj/prometheus-dnssec-exporter";
+    changelog = "https://github.com/chrj/prometheus-dnssec-exporter/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ swendel ];
+    mainProgram = "prometheus-dnssec-exporter";
   };
 })
