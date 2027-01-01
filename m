From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero: tighten the sandbox
Date: Fri, 01 Jan 2027 19:32:58 +0000
Message-ID: <596832.rc5118499456@nixpkgs.nixlore.dev>
In-Reply-To: <596832.rc5019260977@nixpkgs.nixlore.dev>
References: <596832@nixpkgs.nixlore.dev> <596832.rc5019260977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596832#discussion_r5118499456
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101193258.gGdfvaqkJbMQGAJIIy2r2rVGjGXQ77aI1isiX3uCqFY@z>

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -301,46 +344,109 @@ in
> [...]
> +        # proof-of-work with RandomX, which JIT-compiles and so needs memory that is
> +        # writable first and executable afterwards; with that option the daemon fails
> +        # at startup. The two settings above still keep it from executing any file on
> +        # disk, and they need no executable mapping of their own.
> +      };
> +    };
> +
> +    systemd.sockets.monero = {

It's not unrelated. But fine, I can put it into a separate PR.

I think it is related because of the SocketMode, Directory and file permissions. (Also it slipped in from my personal changes as I prefer unix sockets over RPC. I overlooked that the unix socket part wasn't part of upstream at all yet...)
