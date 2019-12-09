From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Mon, 09 Dec 2019 17:55:41 +0000
Message-ID: <75103.rc355594775@nixpkgs.nixlore.dev>
In-Reply-To: <75103.rc355048879@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.rc355048879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r355594775
X-GitHub-Login: sternenseemann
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

I'd love to use `DynamicUser`, but how can I setup a socket for that user beforehand using systemd? Systemd sockets don't seem to have a comparable option...

It is not required to use systemd sockets, but I'd prefer to use socket activation...
