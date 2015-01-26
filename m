From: "Georges Dubus" <georges.dubus@compiletoi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add hostname to /etc/hosts
Date: Mon, 26 Jan 2015 11:04:39 +0000
Message-ID: <5986.patch.0395ed7d9fe5@nixpkgs.nixlore.dev>
In-Reply-To: <5986@nixpkgs.nixlore.dev>
References: <5986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5986/commits/0395ed7d9fe5434f2190bcc716cac0ca562c23d4
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index f99cea7d17b1..833bb006493a 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -123,9 +123,9 @@ in
         # /etc/hosts: Hostname-to-IP mappings.
         "hosts".text =
           ''
-            127.0.0.1 localhost
+            127.0.0.1 localhost ${cfg.hostName}
             ${optionalString cfg.enableIPv6 ''
-              ::1 localhost
+              ::1 localhost ${cfg.hostName}
             ''}
             ${cfg.extraHosts}
           '';
