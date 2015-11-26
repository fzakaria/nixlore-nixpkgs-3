From: "Spencer Whitt" <me@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh module: add /share/zsh to pathsToLink
Date: Thu, 26 Nov 2015 01:21:14 +0000
Message-ID: <11271.patch.308e649ae9b0@nixpkgs.nixlore.dev>
In-Reply-To: <11271@nixpkgs.nixlore.dev>
References: <11271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11271/commits/308e649ae9b022023b49238caea9ad9c95db3ec8
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for completion functions
---
 nixos/modules/programs/zsh/zsh.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 74dd6af0bdde..99653f79b864 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -163,6 +163,8 @@ in
 
     environment.systemPackages = [ pkgs.zsh ];
 
+    environment.pathsToLink = optionals cfg.enableCompletion [ "/share/zsh" ];
+
     #users.defaultUserShell = mkDefault "/run/current-system/sw/bin/zsh";
 
     environment.shells =
