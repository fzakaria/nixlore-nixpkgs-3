From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntlm service: cleanup non working config options
Date: Wed, 14 Jun 2017 22:55:03 +0000
Message-ID: <26578.rc122084440@nixpkgs.nixlore.dev>
In-Reply-To: <26578.rc122072382@nixpkgs.nixlore.dev>
References: <26578@nixpkgs.nixlore.dev> <26578.rc122072382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26578#discussion_r122084440
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cntlm.nix b/nixos/modules/services/networking/cntlm.nix
> @@ -5,110 +5,124 @@ with lib;
> [...]
> -
> -    users.extraUsers.cntlm =  {
> +
> +    users.extraUsers.cntlm = {
>        name = "cntlm";
>        description = "cntlm system-wide daemon";
>        home = "/var/empty";
> +      uid = config.ids.uids.cntlm;

Note that this is a generic comment; I don't know anything about cntlm in particular. It's not as if you *can't* use static uids, just that there should be a considered reason for it :)
