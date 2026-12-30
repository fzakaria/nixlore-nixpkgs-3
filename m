From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/movim: move to systemd-nspawn
Date: Wed, 30 Dec 2026 04:29:21 +0000
Message-ID: <609273.patch.dbce94337863@nixpkgs.nixlore.dev>
In-Reply-To: <609273@nixpkgs.nixlore.dev>
References: <609273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609273/commits/dbce9433786368dad57dd151bb2657e7005acc98
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/movim/ejabberd-h2o.nix  | 2 +-
 nixos/tests/web-apps/movim/prosody-nginx.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/web-apps/movim/ejabberd-h2o.nix b/nixos/tests/web-apps/movim/ejabberd-h2o.nix
index e6f4a83c1b2b..04a1b5dccab1 100644
--- a/nixos/tests/web-apps/movim/ejabberd-h2o.nix
+++ b/nixos/tests/web-apps/movim/ejabberd-h2o.nix
@@ -182,7 +182,7 @@ in
     maintainers = with lib.maintainers; [ toastal ];
   };
 
-  nodes = {
+  containers = {
     server =
       { pkgs, ... }:
       {
diff --git a/nixos/tests/web-apps/movim/prosody-nginx.nix b/nixos/tests/web-apps/movim/prosody-nginx.nix
index 65aa66f2676e..b917e7a0733f 100644
--- a/nixos/tests/web-apps/movim/prosody-nginx.nix
+++ b/nixos/tests/web-apps/movim/prosody-nginx.nix
@@ -23,7 +23,7 @@ in
     maintainers = with lib.maintainers; [ toastal ];
   };
 
-  nodes = {
+  containers = {
     server =
       { pkgs, ... }:
       {
