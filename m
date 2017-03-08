From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iana-etc: 2.30 -> 20170321
Date: Wed, 08 Mar 2017 19:01:35 +0000
Message-ID: <23621.rc104995058@nixpkgs.nixlore.dev>
In-Reply-To: <23621.rc104986432@nixpkgs.nixlore.dev>
References: <23621@nixpkgs.nixlore.dev> <23621.rc104986432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23621#discussion_r104995058
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/iana-etc/default.nix b/pkgs/data/misc/iana-etc/default.nix
> @@ -1,17 +1,83 @@
> [...]
> +      if (/<\/record/ && n && u && p && !c) printf "%-16s %5i/%s\n", n,u,p
> +      if (/<people/) exit
> +    }
> +  '';
> +
> +
> +  phases = [ "installPhase" ];
> +  buildInputs = [ stdenv ];

It shouldn't be; anything that's part of the `stdenv` is added to the build environment implicitly. Adding `stdenv` to inputs is like asking to extend the environment with itself, which at least conceptually is the identity operation (not sure if that's the case in practice).
