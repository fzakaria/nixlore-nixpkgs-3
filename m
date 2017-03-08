From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iana-etc: 2.30 -> 20170321
Date: Wed, 08 Mar 2017 18:25:40 +0000
Message-ID: <23621.rc104986432@nixpkgs.nixlore.dev>
In-Reply-To: <23621.patch.9a7934902ec0@nixpkgs.nixlore.dev>
References: <23621@nixpkgs.nixlore.dev> <23621.patch.9a7934902ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23621#discussion_r104986432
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

Is it really necessary to add `stdenv` to build inputs?
