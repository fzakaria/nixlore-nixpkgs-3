From: "Vincent Bernat" <vincent@bernat.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] znc: require network-online.target to start
Date: Sat, 22 Sep 2018 09:52:35 +0000
Message-ID: <47163.patch.5a01664600df@nixpkgs.nixlore.dev>
In-Reply-To: <47163@nixpkgs.nixlore.dev>
References: <47163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47163/commits/5a01664600dfe11a8fc1996b4abe84f634793019
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZNC fails to connect to a remote IRC server just after boot due to
name resolution failure. For some reason, it keeps the failure in a
local cache and isn't able to recover without a restart.

This happens with znc 1.6.5 in 18.03. This is also reported in various
places, like: https://bugzilla.redhat.com/show_bug.cgi?id=1381580.
This may be fixed in more recent versions of znc. However, it doesn't
hurt to put a hard dependency on network-online.target since znc is of
little use without a proper network connection.
---
 nixos/modules/services/networking/znc.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/znc.nix b/nixos/modules/services/networking/znc.nix
index f817db2ad000..71197458beca 100644
--- a/nixos/modules/services/networking/znc.nix
+++ b/nixos/modules/services/networking/znc.nix
@@ -375,7 +375,8 @@ in
     systemd.services.znc = {
       description = "ZNC Server";
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.service" ];
+      after = [ "network-online.target" ];
+      requires = [ "network-online.target" ];
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
