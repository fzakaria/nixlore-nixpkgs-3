From: "suorcd" <github@bobot.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/angie-api: skip the stale_dns_cache gixy check
Date: Sat, 02 Jan 2027 01:29:40 +0000
Message-ID: <610391.patch.f139702462ab@nixpkgs.nixlore.dev>
In-Reply-To: <610391@nixpkgs.nixlore.dev>
References: <610391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610391/commits/f139702462ab791c188d6c26c156537b54ca4ec5
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Hermes Agent (deepseek-v4.1-flash)
---
 nixos/tests/angie-api.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/tests/angie-api.nix b/nixos/tests/angie-api.nix
index 5e31ceff0247..21d394d48304 100644
--- a/nixos/tests/angie-api.nix
+++ b/nixos/tests/angie-api.nix
@@ -32,6 +32,17 @@ in
           enable = true;
           package = pkgs.angie;
 
+          # The module default skips, plus stale_dns_cache: gixy flags the
+          # hostname in `upstreams."backend-http"` as resolved at start-up
+          # only, and in this test it is resolved statically from extraHosts.
+          checkConfig.skips = [
+            "default_server_flag"
+            "try_files_is_evil_too"
+            "proxy_buffering_off"
+            "ssl_ecdh_curve"
+            "stale_dns_cache"
+          ];
+
           upstreams = {
             "backend-http" = {
               servers = {
