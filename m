From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] postgresql: fix initialScript option
Date: Thu, 15 Oct 2015 14:53:24 +0000
Message-ID: <10401.patch.30797413e9cd@nixpkgs.nixlore.dev>
In-Reply-To: <10401@nixpkgs.nixlore.dev>
References: <10401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10401/commits/30797413e9cd019f33040f2f3d9311f825bd2d39
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add missing files
---
 lib/maintainers.nix                             | 1 +
 nixos/modules/services/databases/postgresql.nix | 1 +
 nixos/release.nix                               | 1 +
 3 files changed, 3 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 6248ecadb7d8..6a885dba6e51 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -299,6 +299,7 @@
   wscott = "Wayne Scott <wsc9tt@gmail.com>";
   wyvie = "Elijah Rum <elijahrum@gmail.com>";
   yarr = "Dmitry V. <savraz@gmail.com>";
+  zagy = "Christian Zagrodnick <cz@flyingcircus.io>";
   z77z = "Marco Maggesi <maggesi@math.unifi.it>";
   zef = "Zef Hemel <zef@zef.me>";
   zimbatm = "zimbatm <zimbatm@zimbatm.com>";
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index bae088c6610e..bef0e65e8267 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -198,6 +198,7 @@ in
                 if [ "$(id -u)" = 0 ]; then
                   chown -R postgres ${cfg.dataDir}
                   su -s ${pkgs.stdenv.shell} postgres -c 'initdb -U root'
+                  touch "${cfg.dataDir}/.first_startup"
                 else
                   # For non-root operation.
                   initdb
diff --git a/nixos/release.nix b/nixos/release.nix
index 1a1ed4bca410..15f2b2c5f18a 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -280,6 +280,7 @@ in rec {
   tests.openssh = callTest tests/openssh.nix {};
   tests.panamax = hydraJob (import tests/panamax.nix { system = "x86_64-linux"; });
   tests.peerflix = callTest tests/peerflix.nix {};
+  tests.postgresql.init = callTest tests/postgresql-init.nix {};
   tests.printing = callTest tests/printing.nix {};
   tests.proxy = callTest tests/proxy.nix {};
   tests.quake3 = callTest tests/quake3.nix {};
