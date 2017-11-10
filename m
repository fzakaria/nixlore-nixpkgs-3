From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postage: replaced by pgmanage-10.0.2
Date: Fri, 10 Nov 2017 12:17:06 +0000
Message-ID: <31241.rc150221317@nixpkgs.nixlore.dev>
In-Reply-To: <31241.rc149183960@nixpkgs.nixlore.dev>
References: <31241@nixpkgs.nixlore.dev> <31241.rc149183960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31241#discussion_r150221317
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/pgmanage.nix b/nixos/modules/services/databases/pgmanage.nix
> @@ -177,28 +176,41 @@ in {
> [...]
> +  options.services.pgmanage = flip mapAttrs pgmanageOptions (name: option:
> +    option // { default = config.services.postage.${name}; }
> +  );
> +
>    config = mkIf cfg.enable {
> -    systemd.services.postage = {
> -      description = "postage - PostgreSQL Administration for the web";
> +    systemd.services.pgmanage = {

ah, I did not notice that this was a backport. I agree we have to be more conservative then for 17.09.
