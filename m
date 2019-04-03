From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-modules/gem: fix path to git checkout
Date: Wed, 03 Apr 2019 21:58:11 +0000
Message-ID: <58940.rc271949350@nixpkgs.nixlore.dev>
In-Reply-To: <58940.patch.eb9293e4d80a@nixpkgs.nixlore.dev>
References: <58940@nixpkgs.nixlore.dev> <58940.patch.eb9293e4d80a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58940#discussion_r271949350
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -179,7 +179,7 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
>        '${version}' \
>        '${lib.escapeShellArgs buildFlags}' \
>        '${attrs.source.url}' \
> -      '${src}' \
> +      '.' \

I think you want to use $NIX_BUILD_TOP here.
