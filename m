From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/firewall: allow DHCPv6 client traffic with the firewalld backend
Date: Sun, 27 Dec 2026 08:41:43 +0000
Message-ID: <607961.patch.3398f98f1ae8@nixpkgs.nixlore.dev>
In-Reply-To: <607961@nixpkgs.nixlore.dev>
References: <607961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607961/commits/3398f98f1ae8acb58a8fa147973f607dcf5f3717
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3 Astra)
---
 nixos/modules/services/networking/firewall-firewalld.nix | 1 +
 nixos/tests/firewalld.nix                                | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/firewall-firewalld.nix b/nixos/modules/services/networking/firewall-firewalld.nix
index 2db34eb1cad1..e01aee2c43a0 100644
--- a/nixos/modules/services/networking/firewall-firewalld.nix
+++ b/nixos/modules/services/networking/firewall-firewalld.nix
@@ -44,6 +44,7 @@ in
       zones = {
         nixos-fw-default = {
           target = if cfg.rejectPackets then "%%REJECT%%" else "DROP";
+          services = lib.optional config.networking.enableIPv6 "dhcpv6-client";
           icmpBlockInversion = true;
           icmpBlocks = lib.mkIf cfg.allowPing [ "echo-request" ];
           ports =
diff --git a/nixos/tests/firewalld.nix b/nixos/tests/firewalld.nix
index 5c1c34e35ece..72ef85c97c97 100644
--- a/nixos/tests/firewalld.nix
+++ b/nixos/tests/firewalld.nix
@@ -31,6 +31,7 @@
     walled.wait_for_unit("httpd")
     # https://github.com/firewalld/firewalld/issues/1571
     walled.wait_until_succeeds("firewall-cmd --state")
+    walled.succeed("firewall-cmd --query-service=dhcpv6-client")
 
     open.wait_for_unit("network.target")
 
