From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-modules/gem: fix path to git checkout
Date: Thu, 04 Apr 2019 19:32:56 +0000
Message-ID: <58940.rc272334202@nixpkgs.nixlore.dev>
In-Reply-To: <58940.rc271949350@nixpkgs.nixlore.dev>
References: <58940@nixpkgs.nixlore.dev> <58940.rc271949350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58940#discussion_r272334202
X-GitHub-Login: erictapen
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

Yeah, I'm quite curious about wether I missed something. Makes sense what you say about that constant parameter. Let's see wether someone else finds a problem here before I refactor that.
