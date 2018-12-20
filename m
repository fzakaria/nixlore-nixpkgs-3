From: "Jeremy Apthorp" <nornagon@nornagon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shairport-sync: don't daemonize
Date: Thu, 20 Dec 2018 06:40:13 +0000
Message-ID: <52554.patch.654c3124b267@nixpkgs.nixlore.dev>
In-Reply-To: <52554@nixpkgs.nixlore.dev>
References: <52554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52554/commits/654c3124b267bb39c23c4c4aedeffe97809afffe
X-GitHub-Login: nornagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag causes the shairport-sync server to attempt to daemonize, but it looks like systemd is already handling that. With the `-d` argument, shairport-sync immediately exits—it seems that something (systemd I'm guessing?) is sending it SIGINT or SIGTERM.

The [upstream systemd unit](https://github.com/mikebrady/shairport-sync/blob/master/scripts/shairport-sync.service.in#L10) doesn't pass `-d`.
---
 nixos/modules/services/networking/shairport-sync.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
index 36ecb74ffc95..90c0689dc7bf 100644
--- a/nixos/modules/services/networking/shairport-sync.nix
+++ b/nixos/modules/services/networking/shairport-sync.nix
@@ -27,7 +27,7 @@ in
       };
 
       arguments = mkOption {
-        default = "-v -d pulse";
+        default = "-v pulse";
         description = ''
           Arguments to pass to the daemon. Defaults to a local pulseaudio
           server.
