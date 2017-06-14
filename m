From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntlm service: cleanup non working config options
Date: Wed, 14 Jun 2017 22:46:55 +0000
Message-ID: <26578.rc122083245@nixpkgs.nixlore.dev>
In-Reply-To: <26578.rc122072382@nixpkgs.nixlore.dev>
References: <26578@nixpkgs.nixlore.dev> <26578.rc122072382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26578#discussion_r122083245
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

It permits referring to a user before the uid/name mapping is established and helps improve data portability (between NixOS hosts). If the service doesn't generate any interesting data and you don't need to refer to its user by uid, a static mapping is just clutter.
