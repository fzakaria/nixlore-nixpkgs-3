From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ejabberd: refactor module, add test
Date: Wed, 17 Apr 2019 05:28:26 +0000
Message-ID: <59731.rc276083799@nixpkgs.nixlore.dev>
In-Reply-To: <59731.patch.2b84c8d5604c@nixpkgs.nixlore.dev>
References: <59731@nixpkgs.nixlore.dev> <59731.patch.2b84c8d5604c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59731#discussion_r276083799
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ejabberd.nix b/nixos/tests/ejabberd.nix
> @@ -0,0 +1,303 @@
> [...]
> +        configFile = "/etc/ejabberd.yml";
> +      };
> +
> +      environment.etc."ejabberd.yml" = {
> +        user = "ejabberd";
> +        mode = "0600";
> +        text = ''
> +loglevel: 3

This should be indented. The indentation will automatically be removed as explained in https://nixos.org/nix/manual/#idm140737317975776.
