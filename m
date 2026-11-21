From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] nixos/movim: move to systemd-nspawn
Date: Sat, 21 Nov 2026 05:45:52 +0000
Message-ID: <591174.patch.6988dda25dd7@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/6988dda25dd729b8b657b92b77cce241101d7077
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/movim/ejabberd-h2o.nix  | 2 +-
 nixos/tests/web-apps/movim/prosody-nginx.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/web-apps/movim/ejabberd-h2o.nix b/nixos/tests/web-apps/movim/ejabberd-h2o.nix
index f1a49bc2c981..5761ea1ef036 100644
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
index f79b22018691..2363ddf8250e 100644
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
