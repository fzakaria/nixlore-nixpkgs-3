From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmilter: Fix a couple of bugs
Date: Sat, 28 Jan 2017 20:21:28 +0000
Message-ID: <21866.rc98338577@nixpkgs.nixlore.dev>
In-Reply-To: <21866.patch.00239ce8e9ba@nixpkgs.nixlore.dev>
References: <21866@nixpkgs.nixlore.dev> <21866.patch.00239ce8e9ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21866#discussion_r98338577
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rmilter.nix b/nixos/modules/services/mail/rmilter.nix
> @@ -7,14 +7,17 @@ let
> [...]
> +    else "${cfg.bindSocket.address}:${toString cfg.bindSocket.port}";
> +  rmilterSocket = if cfg.bindSocket.type == "unix" then unixSocket cfg.bindSocket.path
> +    else inetSocket cfg.bindSocket.address cfg.bindSocket.port;
>  
>    rmilterConf = ''
>      pidfile = /run/rmilter/rmilter.pid;
> -    bind_socket = ${if cfg.socketActivation then "fd:3" else last inetSockets};
> +    bind_socket = ${if cfg.socketActivation then "fd:3" else rspamdSocket};

Shouldn't `rspamdSocket` be `rmilterSocket` instead?
