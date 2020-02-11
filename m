From: "Nikola Knezevic" <nikola@knezevic.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] oauth2_proxy: Start running tests for oauth2_proxy
Date: Tue, 11 Feb 2020 15:36:44 +0000
Message-ID: <79840.patch.3552e610c33e@nixpkgs.nixlore.dev>
In-Reply-To: <79840@nixpkgs.nixlore.dev>
References: <79840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79840/commits/3552e610c33e287ad49f12a7ef7a161e49ee7815
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No NixOS tests yet, but this is better than nothing.
---
 pkgs/servers/oauth2_proxy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/oauth2_proxy/default.nix b/pkgs/servers/oauth2_proxy/default.nix
index 339e84966246..9a2fe3ad5cbe 100644
--- a/pkgs/servers/oauth2_proxy/default.nix
+++ b/pkgs/servers/oauth2_proxy/default.nix
@@ -15,6 +15,8 @@ buildGoPackage rec {
 
   goDeps = ./deps.nix;
 
+  doCheck = true;
+
   # Taken from https://github.com/oauth2-proxy/oauth2-proxy/blob/master/Makefile
   buildFlagsArray = ("-ldflags=-X main.VERSION=${version}");
 
