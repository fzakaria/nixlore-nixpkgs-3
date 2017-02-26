From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpfpm: eliminate build at evaluation time
Date: Sun, 26 Feb 2017 15:52:34 +0000
Message-ID: <23216.rc103108175@nixpkgs.nixlore.dev>
In-Reply-To: <23216.patch.a570df79e6f1@nixpkgs.nixlore.dev>
References: <23216@nixpkgs.nixlore.dev> <23216.patch.a570df79e6f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23216#discussion_r103108175
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -24,12 +24,15 @@ let
> [...]
>  
> -  phpIni = pkgs.writeText "php.ini" ''
> -    ${readFile "${cfg.phpPackage}/etc/php.ini"}
> -
> -    ${cfg.phpOptions}
> -  '';
> -
> +  phpIni = pkgs.stdenv.mkDerivation {

Alternatively, some variaton of
```nix
pkgs.runCommand "php.ini" { inherit (cfg) phpPackage phpOptions; } ''
  cat $phpPackage/etc/php.ini > $out
  echo $phpOptions >> $out
''
```
