From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/kbfs: remove PrivateTmp from user services
Date: Mon, 14 Dec 2026 00:04:58 +0000
Message-ID: <602129.patch.6fac3425145e@nixpkgs.nixlore.dev>
In-Reply-To: <602129@nixpkgs.nixlore.dev>
References: <602129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602129/commits/6fac3425145e1a16967e9644b0bad257f1249c4f
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214000458.PNNAnvlakujRcee0M_RlWnhJBrreftAxkSH9sBRxtPE@z>

PrivateTmp=true was added when the kbfs module was added in 2017
(https://github.com/NixOS/nixpkgs/pull/25610#discussion_r117043940,
https://github.com/NixOS/nixpkgs/commit/abe0da425bb887df59c6b29aacf1a664b7cd646c),
however for _user_ services it was actually ignored until systemd 254 in
2023: https://lwn.net/Articles/939511.
Upstream kbfs units never set it:
https://github.com/keybase/client/blob/master/packaging/linux/systemd/kbfs.service

On recent systemd, PrivateTmp=true actually creates an unprivileged
namespace, forcing NoNewPrivileges and preventing setuid from elevating
to root as well as isolating mounts from the user session.

Remove it so that fusermount3 works.

Assisted-by: Antigravity (Gemini 4 Carbon)
---
 nixos/modules/services/network-filesystems/kbfs.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
index cdab34f779dc..0d520a4dc599 100644
--- a/nixos/modules/services/network-filesystems/kbfs.nix
+++ b/nixos/modules/services/network-filesystems/kbfs.nix
@@ -85,7 +85,6 @@ in
             ExecStart = "${pkgs.kbfs}/bin/kbfsfuse ${toString cfg.extraFlags} \"${cfg.mountPoint}\"";
             ExecStop = "${wrapperDir}/fusermount3 -uz \"${cfg.mountPoint}\"";
             Restart = "on-failure";
-            PrivateTmp = true;
           };
           wantedBy = [ "default.target" ];
         };
@@ -121,7 +120,6 @@ in
             # Note: The /keybase mount point is not currently configurable upstream.
             ExecStart = "${wrapperDir}/keybase-redirector /keybase";
             Restart = "on-failure";
-            PrivateTmp = true;
           };
 
           wantedBy = [ "default.target" ];
