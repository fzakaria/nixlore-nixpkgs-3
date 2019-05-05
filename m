From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add options for declarative device/folder config
Date: Sun, 05 May 2019 11:29:33 +0000
Message-ID: <59985.rc281017146@nixpkgs.nixlore.dev>
In-Reply-To: <59985.patch.58ce06d97b8a@nixpkgs.nixlore.dev>
References: <59985@nixpkgs.nixlore.dev> <59985.patch.58ce06d97b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59985#discussion_r281017146
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -151,6 +383,20 @@ in {
>            RestartForceExitStatus="3 4";
>            User = cfg.user;
>            Group = cfg.group;
> +          ExecStartPre = mkIf (cfg.declarative.cert != null || cfg.declarative.key != null) {

```          ExecStartPre =
            let
              certScript = pkgs.writeShellScriptBin "certScript" (optionalString (cfg.declarative.cert != null)
              ''
                cp ${toString cfg.declarative.cert} ${cfg.configDir}/cert.pem
                chown ${cfg.user}:${cfg.group} ${cfg.configDir}/cert.pem
                chmod 400 ${cfg.configDir}/cert.pem
              '');
              keyScript = pkgs.writeShellScriptBin "keyScript" (optionalString (cfg.declarative.key != null)
              ''
                cp ${toString cfg.declarative.key} ${cfg.configDir}/key.pem
                chown ${cfg.user}:${cfg.group} ${cfg.configDir}/key.pem
                chmod 400 ${cfg.configDir}/key.pem
              '');
            in
            [
              "+${certScript}/bin/certScript"
              "+${keyScript}/bin/keyScript"
            ];
```
Fixing the issue I described, and `ExecStartPre` will be executed with super user rights.
