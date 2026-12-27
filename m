From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/firewall: fix reverse path filtering with the firewalld backend
Date: Sun, 27 Dec 2026 08:41:44 +0000
Message-ID: <607961.patch.af6a5c12b111@nixpkgs.nixlore.dev>
In-Reply-To: <607961@nixpkgs.nixlore.dev>
References: <607961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607961/commits/af6a5c12b1116b8d4ec21524637a5568571198bc
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #482438
Assisted-by: Codex (GPT-6.3 Astra)
---
 nixos/doc/manual/release-notes/rl-2705.section.md    |  3 +++
 .../services/networking/firewall-firewalld.nix       | 12 +++++-------
 nixos/tests/firewalld.nix                            |  7 +++++++
 3 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2cc28dc13ace..ce893d843ad4 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -37,6 +37,9 @@
 - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
   For example, use `ip link add name br0 type bridge` instead of `brctl addbr br0`.
 
+- The `firewalld` backend now correctly maps the `strict` and `loose` modes of [](#opt-networking.firewall.checkReversePath) for IPv4.
+  IPv6 reverse path filtering now also applies to traffic destined for the local host by default.
+
 - SABnzbd 5.2 removed HTTP Basic authentication for the web interface.
   Remove `services.sabnzbd.settings.misc.html_login` from your NixOS configuration or `html_login` from your `sabnzbd.ini`.
   If you set it to `false`, review your reverse proxy and `inet_exposure` settings before upgrading.
diff --git a/nixos/modules/services/networking/firewall-firewalld.nix b/nixos/modules/services/networking/firewall-firewalld.nix
index e01aee2c43a0..f08b4a051df5 100644
--- a/nixos/modules/services/networking/firewall-firewalld.nix
+++ b/nixos/modules/services/networking/firewall-firewalld.nix
@@ -19,9 +19,9 @@ in
       if cfg.checkReversePath == false then
         0
       else if cfg.checkReversePath == "loose" then
-        1
+        2
       else
-        2;
+        1;
 
     services.firewalld = {
       settings = {
@@ -34,12 +34,10 @@ in
         IPv6_rpfilter =
           if cfg.checkReversePath == false then
             "no"
+          else if cfg.checkReversePath == true then
+            "strict"
           else
-            let
-              mode = if cfg.checkReversePath == true then "strict" else cfg.checkReversePath;
-              suffix = if cfg.filterForward then "" else "-forward";
-            in
-            "${mode}${suffix}";
+            cfg.checkReversePath;
       };
       zones = {
         nixos-fw-default = {
diff --git a/nixos/tests/firewalld.nix b/nixos/tests/firewalld.nix
index 72ef85c97c97..9676460e7b15 100644
--- a/nixos/tests/firewalld.nix
+++ b/nixos/tests/firewalld.nix
@@ -15,6 +15,7 @@
 
     open = {
       networking.nftables.enable = true;
+      networking.firewall.checkReversePath = "strict";
       services.firewalld = {
         enable = true;
         settings.DefaultZone = "trusted";
@@ -35,6 +36,12 @@
 
     open.wait_for_unit("network.target")
 
+    with subtest("reverse path filtering"):
+      walled.succeed("test $(sysctl -n net.ipv4.conf.all.rp_filter) = 2")
+      walled.succeed("grep -Fx IPv6_rpfilter=loose /etc/firewalld/firewalld.conf")
+      open.succeed("test $(sysctl -n net.ipv4.conf.all.rp_filter) = 1")
+      open.succeed("grep -Fx IPv6_rpfilter=strict /etc/firewalld/firewalld.conf")
+
     with subtest("walled local httpd works"):
       walled.succeed("curl -v http://localhost/ >&2")
 
