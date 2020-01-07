From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freeswitch: init
Date: Tue, 07 Jan 2020 15:00:12 +0000
Message-ID: <76821.rc363788385@nixpkgs.nixlore.dev>
In-Reply-To: <76821.rc363571786@nixpkgs.nixlore.dev>
References: <76821@nixpkgs.nixlore.dev> <76821.rc363571786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76821#discussion_r363788385
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/freeswitch.nix b/nixos/modules/services/misc/freeswitch.nix
> @@ -0,0 +1,91 @@
> [...]
> +  options = {
> +    services.freeswitch = {
> +      enable = mkEnableOption "FreeSWITCH";
> +      enableReload = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          Reload FreeSWITCH when configuration directory changes (instead of restart).

Reload will call ```fs_cli -x reloadxml``` now, ```SIGHUP``` is not properly documented and seem to only reopen log files. ```reloadxml``` might not be what user would expect so better to have this disabled by default.
