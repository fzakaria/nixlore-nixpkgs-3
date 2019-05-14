From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: support for adding plugins
Date: Tue, 14 May 2019 02:27:19 +0000
Message-ID: <61385.rc283604478@nixpkgs.nixlore.dev>
In-Reply-To: <61385.patch.2a911454d349@nixpkgs.nixlore.dev>
References: <61385@nixpkgs.nixlore.dev> <61385.patch.2a911454d349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61385#discussion_r283604478
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
> @@ -2,34 +2,61 @@
> [...]
> +
> +    passthru = super.passthru // {
> +      withPlugins = morePlugins: withPlugins (morePlugins ++ plugins);
> +    };
> +  });
> +
> +  package = stdenv.mkDerivation rec {
> +    name = "kakoune-${version}";

you can use `pname = "kakoune";` instead
