From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: restart on failure, bind capability only when needed
Date: Mon, 09 Nov 2026 16:14:19 +0000
Message-ID: <579553.rc4515003759@nixpkgs.nixlore.dev>
In-Reply-To: <579553.patch.bd1b606d0801@nixpkgs.nixlore.dev>
References: <579553@nixpkgs.nixlore.dev> <579553.patch.bd1b606d0801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579553#discussion_r4515003759
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109161419.FXGWdadktjsq6ez-AxUzg2zinmJfGhtPwfSilNZr3Uc@z>

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -99,6 +99,23 @@ in
> [...]
> +        ]
> +      );
> +      isPrivileged =
> +        address:
> +        let
> +          port = if lib.isString address then builtins.match ".*:([0-9]+)" address else null;
> +        in
> +        port == null || lib.toInt (lib.head port) < 1024;

`port = null` could also mean that we do not listen I think, it does not always mean use the default port. for example `smtp-server-listen`
https://docs.ntfy.sh/config/#e-mail-publishing
