From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vm: Add trusty-updates to the packages list
Date: Sat, 12 Aug 2017 12:03:21 +0000
Message-ID: <27795.rc132816681@nixpkgs.nixlore.dev>
In-Reply-To: <27795.rc132813814@nixpkgs.nixlore.dev>
References: <27795@nixpkgs.nixlore.dev> <27795.rc132813814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27795#discussion_r132816681
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -1687,6 +1687,10 @@ rec {
>              url = mirror://ubuntu/dists/trusty/universe/binary-amd64/Packages.bz2;
>              sha256 = "558637eeb8e340b871653e2060effe36e064677eca4eae62d9e4138dd402a610";
>            })
> +          (fetchurl {
> +            url = mirror://ubuntu/dists/trusty-updates/main/binary-amd64/Packages.bz2;

Nope. But neither are most of the other package urls in that file.

I take it as a sign that distros generally don't provide stable URLs for their package sets, but I didn't check.
