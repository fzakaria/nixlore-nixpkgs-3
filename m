From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Tue, 10 Dec 2019 13:14:23 +0000
Message-ID: <75103.rc356028444@nixpkgs.nixlore.dev>
In-Reply-To: <75103.rc355048879@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.rc355048879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r356028444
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

@aanderse Did you mean `services.mysql`? I had a look at that one and it does not use systemd sockets.
