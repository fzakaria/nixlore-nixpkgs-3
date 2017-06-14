From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntlm service: cleanup non working config options
Date: Wed, 14 Jun 2017 22:31:09 +0000
Message-ID: <26578.rc122080833@nixpkgs.nixlore.dev>
In-Reply-To: <26578.rc122072382@nixpkgs.nixlore.dev>
References: <26578@nixpkgs.nixlore.dev> <26578.rc122072382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26578#discussion_r122080833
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

There's no need to hard-code uids; if none is provided, the system allocates one upon activation.
