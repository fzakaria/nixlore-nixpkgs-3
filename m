From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-modules/gem: fix path to git checkout
Date: Thu, 04 Apr 2019 17:50:25 +0000
Message-ID: <58940.rc272295096@nixpkgs.nixlore.dev>
In-Reply-To: <58940.rc271949350@nixpkgs.nixlore.dev>
References: <58940@nixpkgs.nixlore.dev> <58940.rc271949350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58940#discussion_r272295096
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

I suppose there's not. It seems weird to have the parameter that only receives (AFAICT) a constant value, though. Either it should be removed as a parameter (and the receiving script updated appropriately) or the variation is significant and there's something we're missing?

Thanks for making the experiment. I'm sorry for the bum steer.
