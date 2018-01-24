From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postfix: fix default postfix config
Date: Wed, 24 Jan 2018 22:35:32 +0000
Message-ID: <34060.rc163700353@nixpkgs.nixlore.dev>
In-Reply-To: <34060.rc163697949@nixpkgs.nixlore.dev>
References: <34060@nixpkgs.nixlore.dev> <34060.rc163697949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34060#discussion_r163700353
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -24,7 +24,7 @@ let
>      then [ (concatStringsSep ", " (map (s: "reject_rbl_client " + s) cfg.dnsBlacklists)) ]
>      else [];
>  
> -  clientRestrictions = concatStringsSep ", " (clientAccess ++ dnsBl);
> +  clientRestrictions = clientAccess ++ dnsBl;

I think I made a mistake there, as I can't think of why I did that. Thank you 👍
