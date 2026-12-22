From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monero: tighten the sandbox
Date: Tue, 22 Dec 2026 15:07:57 +0000
Message-ID: <596832.rc5019260977@nixpkgs.nixlore.dev>
In-Reply-To: <596832.patch.cb6fa34d1e64@nixpkgs.nixlore.dev>
References: <596832@nixpkgs.nixlore.dev> <596832.patch.cb6fa34d1e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596832#discussion_r5019260977
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222150757.cFxwvusyGI1jkBLtq8F5GrolnB9Dhm9HXxtcAU9KDNE@z>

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

This is also unrelated and I don't think it's very useful, as the RPC is always enabled.
