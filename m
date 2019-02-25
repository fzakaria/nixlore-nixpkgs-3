From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: fix startWhenNeeded and listenAddresses combination
Date: Mon, 25 Feb 2019 11:08:37 +0000
Message-ID: <56326.rc259776328@nixpkgs.nixlore.dev>
In-Reply-To: <56326.rc259708650@nixpkgs.nixlore.dev>
References: <56326@nixpkgs.nixlore.dev> <56326.rc259708650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56326#discussion_r259776328
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -400,7 +400,10 @@ in
>          sockets.sshd =
>            { description = "SSH Socket";
>              wantedBy = [ "sockets.target" ];
> -            socketConfig.ListenStream = cfg.ports;
> +            socketConfig.ListenStream = if cfg.listenAddresses != [] then
> +              map (l: "${l.addr}:${toString (if l.port != null then l.port else 22)}") cfg.listenAddresses
> +            else
> +              cfg.ports;

@vcunat good point! I'll try to find some solution for it...
