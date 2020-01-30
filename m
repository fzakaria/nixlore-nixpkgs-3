From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/29] maintainers: add happy-river
Date: Thu, 30 Jan 2020 05:17:26 +0000
Message-ID: <78810.patch.c623b59deb6d@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/c623b59deb6ddc7c9f3f187f029d7558ca552d39
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              | 6 ++++++
 nixos/modules/services/web-apps/mastodon.nix | 2 ++
 nixos/tests/mastodon/package-tests.nix       | 2 +-
 nixos/tests/mastodon/webserver.nix           | 2 +-
 pkgs/servers/mastodon/default.nix            | 2 +-
 5 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4660b7a1cada..2654fd61874b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3260,6 +3260,12 @@
     githubId = 4336207;
     name = "Rohit Goswami";
   };
+  happy-river = {
+    email = "happyriver93@runbox.com";
+    github = "happy-river";
+    githubId = 54728477;
+    name = "Happy River";
+  };
   haslersn = {
     email = "haslersn@fius.informatik.uni-stuttgart.de";
     github = "haslersn";
diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 8085cc3184fb..19a9b30217dd 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -523,4 +523,6 @@ in {
     users.groups.mastodon = lib.mkIf (cfg.group == "mastodon") { };
   };
 
+  meta.maintainers = with lib.maintainers; [ happy-river ];
+
 }
diff --git a/nixos/tests/mastodon/package-tests.nix b/nixos/tests/mastodon/package-tests.nix
index fd60942d8eb5..ffcb11378d1b 100644
--- a/nixos/tests/mastodon/package-tests.nix
+++ b/nixos/tests/mastodon/package-tests.nix
@@ -4,7 +4,7 @@ import ../make-test-python.nix ({ pkgs, ...} :
 {
   name = "mastodon-package-tests";
   meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [];
+    maintainers = [ happy-river ];
   };
 
   nodes = let
diff --git a/nixos/tests/mastodon/webserver.nix b/nixos/tests/mastodon/webserver.nix
index 5e8cc57e9592..54b2bf82e47e 100644
--- a/nixos/tests/mastodon/webserver.nix
+++ b/nixos/tests/mastodon/webserver.nix
@@ -10,7 +10,7 @@ import ../make-test-python.nix ({ pkgs, ...} : let
 in {
   name = "mastodon-webserver";
   meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [];
+    maintainers = [ happy-river ];
   };
 
   nodes = let
diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
index b7f1b12a9ad9..e307a4132d28 100644
--- a/pkgs/servers/mastodon/default.nix
+++ b/pkgs/servers/mastodon/default.nix
@@ -74,6 +74,6 @@ in stdenv.mkDerivation {
     description = "Self-hosted, globally interconnected microblogging software based on ActivityPub";
     homepage = "https://joinmastodon.org";
     license = licenses.agpl3;
-    maintainers = with maintainers; [ petabyteboy ];
+    maintainers = with maintainers; [ petabyteboy happy-river ];
   };
 }
