From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/snapper: order snapperd after user and group lookups
Date: Sat, 19 Dec 2026 23:28:19 +0000
Message-ID: <604851.patch.f658799f55cf@nixpkgs.nixlore.dev>
In-Reply-To: <604851@nixpkgs.nixlore.dev>
References: <604851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604851/commits/f658799f55cfa6f39909251e151891ab09b96e26
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If snapperd starts before NSS providers are ready, it skips users and
groups it cannot resolve. They remain locked out even after lookups
start working.
---
 nixos/modules/services/misc/snapper.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index ed4d2ca317bc..0f0ba0077c3f 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -279,6 +279,10 @@ in
       systemd.services.snapperd = {
         description = "DBus interface for snapper";
         inherit documentation;
+
+        # snapperd resolves ALLOW_USERS and ALLOW_GROUPS when it loads its configs.
+        after = [ "nss-user-lookup.target" ];
+
         serviceConfig = {
           Type = "dbus";
           BusName = "org.opensuse.Snapper";
