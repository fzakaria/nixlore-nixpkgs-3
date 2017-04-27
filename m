From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Shibboleth Service Provider
Date: Thu, 27 Apr 2017 13:41:34 +0000
Message-ID: <25255.rc113697833@nixpkgs.nixlore.dev>
In-Reply-To: <25255.patch.dfcc8dd48c06@nixpkgs.nixlore.dev>
References: <25255@nixpkgs.nixlore.dev> <25255.patch.dfcc8dd48c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25255#discussion_r113697833
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/shibboleth-sp/default.nix b/pkgs/development/libraries/shibboleth-sp/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    "--with-xmltooling=${xml-tooling-c}"
> +    "--with-saml=${opensaml-cpp}"
> +    "--with-fastcgi"
> +  ];
> +
> +  meta = {
> +    # apu-1-config was removed from xcode and setting --with-apu1=${aprutil} doesn't
> +    # fix the issue, neithe does --with-apu1=${aprutil}/bin/apu-1-config

I just tried passing in `--without-apxs` in the `configureFlags` on Darwin and it seemed to fix the build. I assume that's what it's inferring on the Linux build anyway, since the apache crap isn't in scope and it can't find it. The main issue is that the configure script is trying to be helpful and look at `/usr/bin`, but in doing so it runs into tooling installed by the Apple SDK and gets confused when it doesn't actually work.
