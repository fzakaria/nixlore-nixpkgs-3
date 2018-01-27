From: =?utf-8?b?TmV0aXggKEVzcGluZXQgRnJhbmPMp29pcyk=?= <dev.espinetfrancois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sshd: added missing systemd controls
Date: Sat, 27 Jan 2018 15:12:43 +0000
Message-ID: <34331.patch.723b5f861f1e@nixpkgs.nixlore.dev>
In-Reply-To: <34331@nixpkgs.nixlore.dev>
References: <34331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34331/commits/723b5f861f1ec954bc028fc0de0f4d7b0b606594
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added after= and requires= systemd order options.
Without the two options, sshd fails to start if
ip binding is configured in ssh_config (because
ip address is not defined when sshd starts)

This fixes issue #30903 for sshd service.
---
 nixos/modules/services/networking/ssh/sshd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index e50c4dbacf36..0566a50f26d3 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -257,7 +257,8 @@ in
         service =
           { description = "SSH Daemon";
             wantedBy = optional (!cfg.startWhenNeeded) "multi-user.target";
-            after = [ "network.target" ];
+            after = [ "network-online.target" ];
+            requires = [ "network-online.target" ];
             stopIfChanged = false;
             path = [ cfgc.package pkgs.gawk ];
             environment.LD_LIBRARY_PATH = nssModulesPath;
