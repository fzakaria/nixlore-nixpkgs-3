From: "Danylo Hlynskyi" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos containers: remove --keep-unit (revert 810680bcae1f8ca23744544e87fbf03b705e9493)
Date: Sat, 15 Feb 2020 08:51:27 +0000
Message-ID: <80169.patch.a3c4183d7b66@nixpkgs.nixlore.dev>
In-Reply-To: <80169@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169/commits/a3c4183d7b66e73bd2afcdafb0090982d70143bb
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/43652
Fixes https://github.com/NixOS/nixpkgs/issues/16753
Alternative fix for https://github.com/NixOS/nixpkgs/pull/39717
The fix in https://github.com/NixOS/nixpkgs/pull/76719 was not enough

`--keep-unit` ties systemd-nspawn container to systemd unit. When
unit is restarted (ie atomic operation "restart", not two separate
"stop" and "start") systemd assumes that unit didn't disappear.
Hence machine won't disappear.

If unit is stopped (or stopped due to failure), associated machine is also stopped,
so service can start fresh.

Resource slice isn't changed though - it is machine.slice by default for
nspawn containers.
---
 nixos/modules/virtualisation/containers.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 02de5801da25..affff2661ac3 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -129,7 +129,6 @@ let
       # Run systemd-nspawn without startup notification (we'll
       # wait for the container systemd to signal readiness).
       exec ${config.systemd.package}/bin/systemd-nspawn \
-        --keep-unit \
         -M "$INSTANCE" -D "$root" $extraFlags \
         $EXTRA_NSPAWN_FLAGS \
         --notify-ready=yes \
