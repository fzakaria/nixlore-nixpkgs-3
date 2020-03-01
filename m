From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/acme: renew after rebuild and on boot
Date: Sun, 01 Mar 2020 13:49:35 +0000
Message-ID: <81435.patch.bbd9e39758ed@nixpkgs.nixlore.dev>
In-Reply-To: <81435@nixpkgs.nixlore.dev>
References: <81435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81435/commits/bbd9e39758edbf6f2f864f9d418ea6abce18b233
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #81069

(cherry picked from commit 5ff9441471e4a63be0eb60632a26ad33f2a4afc3)
---
 nixos/modules/security/acme.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index 238c18242c19..9e660b3d6a3b 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -294,6 +294,7 @@ in
                   description = "Renew ACME Certificate for ${cert}";
                   after = [ "network.target" "network-online.target" ];
                   wants = [ "network-online.target" ];
+                  wantedBy = [ "multi-user.target" ];
                   serviceConfig = {
                     Type = "oneshot";
                     # With RemainAfterExit the service is considered active even
