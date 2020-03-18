From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tailscale: build using Go 1.13 explicitly.
Date: Wed, 18 Mar 2020 07:48:23 +0000
Message-ID: <82831.patch.609a3da59e64@nixpkgs.nixlore.dev>
In-Reply-To: <82831@nixpkgs.nixlore.dev>
References: <82831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82831/commits/609a3da59e6491ea923e7a8aa25d946483d248ae
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tailscale does not support Go 1.12.

Signed-off-by: David Anderson <dave@natulte.net>
---
 pkgs/servers/tailscale/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index e4cc0889c31f..ebcd5d3b5617 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -1,6 +1,6 @@
-{ lib, buildGoModule, fetchFromGitHub, makeWrapper, iptables, iproute }:
+{ lib, buildGo113Module, fetchFromGitHub, makeWrapper, iptables, iproute }:
 
-buildGoModule rec {
+buildGo113Module rec {
   pname = "tailscale";
   version = "0.97";
 
