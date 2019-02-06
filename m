From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.6.1 -> 3.9.0
Date: Wed, 06 Feb 2019 14:26:48 +0000
Message-ID: <54115.rc254290756@nixpkgs.nixlore.dev>
In-Reply-To: <54115.patch.d4b243905f21@nixpkgs.nixlore.dev>
References: <54115@nixpkgs.nixlore.dev> <54115.patch.d4b243905f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54115#discussion_r254290756
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-rebar-deps.nix b/pkgs/development/beam-modules/fetch-rebar-deps.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation ({
> +  name = "rebar-deps-${name}-${version}";
> +
> +  phases = [ "downloadPhase" "installPhase" ];
> +
> +  downloadPhase = ''
> +    cp ${src} .
> +    HOME='.' DEBUG=1 ${rebar3}/bin/rebar3 get-deps

For what it's worth, this will only work on `rebar3-open` because it is not hermetic. How does this really differ from the current `fetchHex` (aside from it possibly getting non-hex deps)?
