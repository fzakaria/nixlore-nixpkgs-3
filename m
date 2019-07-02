From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: init at 1.2.1
Date: Tue, 02 Jul 2019 10:11:56 +0000
Message-ID: <63853.rc299408146@nixpkgs.nixlore.dev>
In-Reply-To: <63853.rc298322177@nixpkgs.nixlore.dev>
References: <63853@nixpkgs.nixlore.dev> <63853.rc298322177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63853#discussion_r299408146
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/galario/default.nix b/pkgs/applications/science/astronomy/galario/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  srcs = [
> +    (fetchurl {
> +      url = "https://github.com/mtazzari/galario/archive/v${version}.tar.gz";
> +      sha256 = "1m1lc6z5db6h2l719080jlh2aaaa82p1ddfzsv0kqlh6biyx6psq";
> +    })
> +    (fetchurl {
> +      url = "https://github.com/UCL/GreatCMakeCookOff/archive/v2.1.9.tar.gz";

These are cmake recipes that are needed to build galario. I don't think that other packages use them, so I didn't create a separate package for it. Instead I merely copy them in the source directory. 

I've added a short comment in the package.
