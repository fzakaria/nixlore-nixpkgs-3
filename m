From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot2: added ssl_dh using security.dhparams
Date: Mon, 30 Apr 2018 06:20:56 +0000
Message-ID: <39507.rc184916606@nixpkgs.nixlore.dev>
In-Reply-To: <39507.rc184409893@nixpkgs.nixlore.dev>
References: <39507@nixpkgs.nixlore.dev> <39507.rc184409893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39507#discussion_r184916606
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -297,10 +298,15 @@ in
>  
>  
>    config = mkIf cfg.enable {
> -
>      security.pam.services.dovecot2 = mkIf cfg.enablePAM {};
>  
> -    services.dovecot2.protocols =
> +    security.dhparams = mkIf (! isNull(cfg.sslServerCert)) {

seems there all kind of forms:
```
lib/sources.nix:             in if   isNull matchRef
lib/sources.nix:             in if   isNull matchRef
lib/trivial.nix:  mapNullable = f: a: if isNull a then a else f a;
nixos/maintainers/option-usages.nix:         if !(isNull testOption) then [ testOption ]
nixos/modules/config/fonts/fontconfig-penultimate.nix:      fcPackage = if builtins.isNull version
nixos/modules/config/fonts/fontconfig.nix:        fcPackage = if builtins.isNull version
nixos/modules/config/sysctl.nix:        checkType = x: isBool x || isString x || isInt x || isNull x;
nixos/modules/programs/ssmtp.nix:        ${optionalString (!isNull cfg.authPassFile) "AuthPassFile=${cfg.authPassFile}"}
nixos/modules/services/backup/znapzend.nix:  nullOff = b: if isNull b then "off" else toString b;
nixos/modules/services/backup/znapzend.nix:      "" = optionalString (! isNull host) "${host}:" + dataset;
nixos/modules/services/continuous-integration/buildkite-agent.nix:      { assertion = cfg.hooksPath == hooksDir || all isNull (attrValues cfg.hooks);
nixos/modules/services/continuous-integration/jenkins/default.nix:              if isNull cfg.plugins
nixos/modules/services/databases/pgmanage.nix:      ${optionalString (!isNull cfg.loginGroup) "login_group = ${cfg.loginGroup}"}
nixos/modules/services/databases/pgmanage.nix:      ${optionalString (!isNull cfg.tls) ''

```

my favorite:
```
nixos/modules/services/networking/znc.nix:  notNull = a: ! isNull a;
```
