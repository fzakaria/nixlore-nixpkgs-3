From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palp: init at 2.1
Date: Wed, 11 Apr 2018 15:33:31 +0000
Message-ID: <38756.rc180799375@nixpkgs.nixlore.dev>
In-Reply-To: <38756.rc180797926@nixpkgs.nixlore.dev>
References: <38756@nixpkgs.nixlore.dev> <38756.rc180797926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38756#discussion_r180799375
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20215,7 +20215,8 @@ with pkgs;
>  
>    pari = callPackage ../applications/science/math/pari { tex = texlive.combined.scheme-basic; };
>    gp2c = callPackage ../applications/science/math/pari/gp2c.nix { };
> -  pari-unstable = callPackage ../applications/science/math/pari/unstable.nix {};

I removed it because `pari-unstable` is older than regular `pari` and not updated anymore (http://pari.math.u-bordeaux.fr/pub/pari/unstable/).

But that wasn't meant to be in this PR, I'll remove it.
