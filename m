From: "Sander Mirck" <sandermirck@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/haproxy: reload on config change
Date: Wed, 16 Dec 2026 19:26:26 +0000
Message-ID: <603373.patch.c2dd88ce0051@nixpkgs.nixlore.dev>
In-Reply-To: <603373@nixpkgs.nixlore.dev>
References: <603373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603373/commits/c2dd88ce00519bc901edca5fab6262c6d3f65293
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The haproxy module sets up ExecReload (USR2 hot reload) and even
creates the /etc/haproxy.cfg indirection "needed to support
reloading", but it never tells systemd that the service should be
reloaded when the config changes. So after editing
services.haproxy.config and running nixos-rebuild switch, the
running process keeps serving the old config until the user
manually runs systemctl reload haproxy.

Add reloadTriggers = [ haproxyCfg ] so switch reloads (rather than
restarts) the service whenever the generated config changes. Same
pattern as services.nginx with enableReload.

Tested on x86_64-linux: nix build .#nixosTests.haproxy passes,
including its reload subtest; nixfmt --check passes.

Resolves #603365

Assisted-by: OpenCode (Muse Ember 1.1)
---
 nixos/modules/services/networking/haproxy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/haproxy.nix b/nixos/modules/services/networking/haproxy.nix
index 0d9271854882..9e8a536e6059 100644
--- a/nixos/modules/services/networking/haproxy.nix
+++ b/nixos/modules/services/networking/haproxy.nix
@@ -60,6 +60,7 @@ in
       description = "HAProxy";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
+      reloadTriggers = [ haproxyCfg ];
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
