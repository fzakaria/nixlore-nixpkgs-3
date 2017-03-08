From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iana-etc: 2.30 -> 20170321
Date: Wed, 08 Mar 2017 19:32:00 +0000
Message-ID: <23621.rc105002296@nixpkgs.nixlore.dev>
In-Reply-To: <23621.rc104986432@nixpkgs.nixlore.dev>
References: <23621@nixpkgs.nixlore.dev> <23621.rc104986432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23621#discussion_r105002296
X-GitHub-Login: c0bw3b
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

It makes total sense indeed.
Just tested without that input and it works the same. I will remove it.
