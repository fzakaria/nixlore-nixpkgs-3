From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freeswitch: init
Date: Tue, 07 Jan 2020 02:46:14 +0000
Message-ID: <76821.rc363571786@nixpkgs.nixlore.dev>
In-Reply-To: <76821.patch.0a43e431ca85@nixpkgs.nixlore.dev>
References: <76821@nixpkgs.nixlore.dev> <76821.patch.0a43e431ca85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76821#discussion_r363571786
X-GitHub-Login: infinisil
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

Is there any reason anybody would want this to be `false`? If not, you could even remove this option and not make this configurable
