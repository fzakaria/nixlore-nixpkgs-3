From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freeswitch: init
Date: Tue, 07 Jan 2020 16:04:16 +0000
Message-ID: <76821.rc363821481@nixpkgs.nixlore.dev>
In-Reply-To: <76821.rc363571786@nixpkgs.nixlore.dev>
References: <76821@nixpkgs.nixlore.dev> <76821.rc363571786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76821#discussion_r363821481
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

I have no idea but this is the first line from [docs](https://freeswitch.org/confluence/display/FREESWITCH/Reloading):
>When is a ```reloadxml``` sufficient for "reloading and moving on"? This can be a tricky question. Sometimes reloading XML is sufficient. Sometimes more is needed.
