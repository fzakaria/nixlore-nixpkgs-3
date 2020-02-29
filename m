From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.GlibObjectIntrospection: needs cairo to build test libs
Date: Sat, 29 Feb 2020 18:47:38 +0000
Message-ID: <68115.c592981086@nixpkgs.nixlore.dev>
In-Reply-To: <68115@nixpkgs.nixlore.dev>
References: <68115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68115#issuecomment-592981086
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to `nix-locate` (great tool for debugging these kind of issues BTW, see https://github.com/bennofs/nix-index ):
> 
> ```
> $ nix-locate libregress.so
> gnome3.gjs.out                                  121,984 x /nix/store/4855j0vvm39rkcqdxdk8rnklj1gs00w2-gjs-1.56.2/lib/gjs/libregress.so
> ```

Thanks for the hint. However, adding `pkgs.gnome3.gjs` to `propagatedBuildInputs` doesn't seem to fix the tests. Did you have something else in mind?
