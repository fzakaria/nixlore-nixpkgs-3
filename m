From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/git-pages: rename `settings.server.caddy` to `proxy`
Date: Wed, 09 Sep 2026 19:59:38 +0000
Message-ID: <561714.patch.0654e5b89206@nixpkgs.nixlore.dev>
In-Reply-To: <561714@nixpkgs.nixlore.dev>
References: <561714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561714/commits/0654e5b892064683383e9ed23b7b0b4ccbec7fed
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-pages 0.10.2 renames the `[server].caddy` key to `proxy`, and stops
at start on an unknown key.

Assisted-by: Claude:claude-fable-5-2
---
 nixos/modules/services/web-servers/git-pages.nix | 4 ++--
 nixos/tests/git-pages-modular.nix                | 2 +-
 nixos/tests/git-pages.nix                        | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-servers/git-pages.nix b/nixos/modules/services/web-servers/git-pages.nix
index dc61ae56ac51..c98d381edf32 100644
--- a/nixos/modules/services/web-servers/git-pages.nix
+++ b/nixos/modules/services/web-servers/git-pages.nix
@@ -56,7 +56,7 @@ in
 
         This has no effect while that listener keeps its default address, which
         accepts connections from localhost only. The
-        {option}`services.git-pages.settings.server.caddy` and
+        {option}`services.git-pages.settings.server.proxy` and
         {option}`services.git-pages.settings.server.metrics` endpoints stay
         closed; they are for a reverse proxy and for a metrics scraper on the
         same host.
@@ -147,7 +147,7 @@ in
             '';
           };
 
-          caddy = lib.mkOption {
+          proxy = lib.mkOption {
             type = lib.types.str;
             default = "tcp/localhost:3001";
             description = ''
diff --git a/nixos/tests/git-pages-modular.nix b/nixos/tests/git-pages-modular.nix
index c7e19b7cf846..a7707dfbe215 100644
--- a/nixos/tests/git-pages-modular.nix
+++ b/nixos/tests/git-pages-modular.nix
@@ -10,7 +10,7 @@
       git-pages = {
         settings.server = {
           pages = "tcp/:3000";
-          caddy = "tcp/:3001";
+          proxy = "tcp/:3001";
           metrics = "tcp/:3002";
         };
       };
diff --git a/nixos/tests/git-pages.nix b/nixos/tests/git-pages.nix
index e4fe835a7682..03391ef59930 100644
--- a/nixos/tests/git-pages.nix
+++ b/nixos/tests/git-pages.nix
@@ -15,7 +15,7 @@
         # grants for one. nginx takes port 80 in front of it.
         pages = "tcp/:81";
         # A single dash disables a listener.
-        caddy = "-";
+        proxy = "-";
       };
       # The secrets file takes the same keys as `settings` and wins over it, so
       # a moved metrics endpoint shows that git-pages read it.
