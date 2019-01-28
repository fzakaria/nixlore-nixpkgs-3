From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/openstackImage: default hostname is empty string
Date: Mon, 28 Jan 2019 14:28:50 +0000
Message-ID: <54800.patch.78acac050ff2@nixpkgs.nixlore.dev>
In-Reply-To: <54800@nixpkgs.nixlore.dev>
References: <54800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54800/commits/78acac050ff27eb45332095935ab112de31d065d
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to let the `ec2-data.nix` module sets the hostname from the
metadata API value.
---
 nixos/modules/virtualisation/openstack-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/openstack-config.nix b/nixos/modules/virtualisation/openstack-config.nix
index 7f4799d1719a..9d8f2ac245d6 100644
--- a/nixos/modules/virtualisation/openstack-config.nix
+++ b/nixos/modules/virtualisation/openstack-config.nix
@@ -29,6 +29,9 @@ with lib;
       passwordAuthentication = mkDefault false;
     };
 
+    # Force getting the hostname from Openstack metadata.
+    networking.hostName = mkDefault "";
+
     systemd.services.openstack-init = {
       path = [ pkgs.wget ];
       description = "Fetch Metadata on startup";
