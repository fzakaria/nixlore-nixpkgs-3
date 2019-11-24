From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unit: 1.12.0 -> 1.13.0
Date: Sun, 24 Nov 2019 09:01:05 +0000
Message-ID: <73491.rc349910682@nixpkgs.nixlore.dev>
In-Reply-To: <73491.patch.d5f8c4b1d18b@nixpkgs.nixlore.dev>
References: <73491@nixpkgs.nixlore.dev> <73491.patch.d5f8c4b1d18b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73491#discussion_r349910682
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
> @@ -46,13 +60,19 @@ stdenv.mkDerivation rec {
> [...]
> -    ${optionalString withPython     "./configure python  --module=python    --config=${python}/bin/python-config  --lib-path=${python}/lib"}
> -    ${optionalString withPHP72      "./configure php     --module=php72     --config=${php72.dev}/bin/php-config  --lib-path=${php72}/lib"}
> -    ${optionalString withPHP73      "./configure php     --module=php73     --config=${php73.dev}/bin/php-config  --lib-path=${php73}/lib"}
> -    ${optionalString withPerl       "./configure perl    --module=perl      --perl=${perl}/bin/perl"}
> -    ${optionalString withPerldevel  "./configure perl    --module=perl529   --perl=${perldevel}/bin/perl"}
> -    ${optionalString withRuby_2_4   "./configure ruby    --module=ruby24    --ruby=${ruby_2_4}/bin/ruby"}
> -    ${optionalString withRuby       "./configure ruby    --module=ruby      --ruby=${ruby}/bin/ruby"}
> +    ${optionalString withPython27   "./configure python --module=python27 --config=${python27}/bin/python2.7-config   --lib-path=${python27}/lib"}

Please don't add all the separate Python config lines as this is bound to get outdated. Instead, have it once and make it variable. In case of `python3` packages, always use `python3-config` so we don't have to bother with the `m` version.
