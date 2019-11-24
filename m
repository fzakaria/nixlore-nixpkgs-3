From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] plasma-hud:patchPhase->postPatch
Date: Sun, 24 Nov 2019 23:01:55 +0000
Message-ID: <74085.patch.71bd36eb8d7c@nixpkgs.nixlore.dev>
In-Reply-To: <74085@nixpkgs.nixlore.dev>
References: <74085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74085/commits/71bd36eb8d7c6c91dde432b3ca4c1560cc97de52
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/misc/plasma-hud/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/plasma-hud/default.nix b/pkgs/misc/plasma-hud/default.nix
index 557feac07932..4116751f4fec 100644
--- a/pkgs/misc/plasma-hud/default.nix
+++ b/pkgs/misc/plasma-hud/default.nix
@@ -20,7 +20,7 @@ python3.pkgs.buildPythonApplication rec{
     gobject-introspection
   ];
   format = "other";
-  patchPhase = ''
+  postPatch = ''
     sed -i "s:/usr/lib/plasma-hud:$out/bin:" etc/xdg/autostart/plasma-hud.desktop
   '';
 
