From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/dawarich: fix dawarich-rails insufficient permission for env files
Date: Tue, 28 Jul 2026 22:48:24 +0000
Message-ID: <546856.patch.2abecd1b245a@nixpkgs.nixlore.dev>
In-Reply-To: <546856@nixpkgs.nixlore.dev>
References: <546856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546856/commits/2abecd1b245a3f973c874c648917481769cb1d1b
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the env files were not owned by the dawarich user/group, the script
would not have been able to read it by sourcing it. Instead, it is now
loaded via systemd's EnvironmentFile property, just like in the systemd
service.
---
 nixos/modules/services/web-apps/dawarich.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
index 1ef188ed780d..de9d95d36461 100644
--- a/nixos/modules/services/web-apps/dawarich.nix
+++ b/nixos/modules/services/web-apps/dawarich.nix
@@ -142,9 +142,7 @@ let
 
     text =
       let
-        sourceExtraEnv = lib.concatMapStrings (p: "source ${p}\n") cfg.extraEnvFiles;
         command = pkgs.writeShellScript "dawarich-rails-unwrapped" ''
-          ${sourceExtraEnv}
           ${loadCredentialsIntoEnv}
           export RAILS_ROOT="${cfg.package}"
           exec ${lib.getExe' cfg.package "rails"} "$@"
@@ -159,6 +157,7 @@ let
           ${
             lib.escapeShellArgs (map (credential: "--property=LoadCredential=${credential}") loadCredentials)
           } \
+          ${lib.escapeShellArgs (map (file: "--property=EnvironmentFile=${file}") cfg.extraEnvFiles)} \
           ${
             lib.escapeShellArgs (lib.mapAttrsToList (name: value: "--setenv=${name}=${toString value}") env')
           } \
