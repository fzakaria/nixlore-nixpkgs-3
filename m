From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] nixos/movim: move to systemd-nspawn
Date: Sat, 21 Nov 2026 05:45:52 +0000
Message-ID: <591174.patch.44e7f236ec5e@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/44e7f236ec5e9903f216f17340c72fa54db48464
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054552.plRIgpP1YfQc94ePCm2hI1Mce1MU_A9--NYqf0tru-k@z>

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
