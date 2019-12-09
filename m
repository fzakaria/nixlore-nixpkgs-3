From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Mon, 09 Dec 2019 21:21:42 +0000
Message-ID: <75103.rc355690950@nixpkgs.nixlore.dev>
In-Reply-To: <75103.rc355048879@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.rc355048879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r355690950
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -0,0 +1,90 @@
> [...]
> +      requires = [ "spacecookie.socket" ];
> +
> +      preStart = ''
> +        mkdir -p ${cfg.root}
> +        chown ${cfg.user}:${cfg.user} ${cfg.root}
> +      '';
> +
> +      serviceConfig = {

You can set a `User` and `Group` value with `DynamicUser`. I wonder if that would work or not... it does with `mysql` iirc.
