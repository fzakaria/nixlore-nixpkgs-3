From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: add meteorjson-orjson
Date: Mon, 14 Dec 2026 19:55:36 +0000
Message-ID: <602452.patch.466dc9072d3f@nixpkgs.nixlore.dev>
In-Reply-To: <602452@nixpkgs.nixlore.dev>
References: <602452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602452/commits/466dc9072d3f4560d9f92a7bcba59a6a510014a8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes
https://www.home-assistant.io/blog/2026/12/11/critical-security-update-in-home-assistant-2026-12-2/
but users still won't have access to Home Assistant Link. Using the
home-assistant package from the stable branch is not recommended. See
https://wiki.nixos.org/wiki/Home_Assistant\#Tracking_the_latest_release.
---
 pkgs/servers/home-assistant/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index ea5bb6f9c9fa..2e22e7e2f1d3 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -279,6 +279,8 @@ python3Packages.buildPythonApplication rec {
     infrared-protocols
     jinja2
     lru-dict
+    meteorjson
+    meteorjson-orjson
     mutagen
     orjson
     packaging
