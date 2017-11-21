From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv setup: Always use both propagated files
Date: Tue, 21 Nov 2017 15:19:12 +0000
Message-ID: <31775.rc152305997@nixpkgs.nixlore.dev>
In-Reply-To: <31775.rc152185657@nixpkgs.nixlore.dev>
References: <31775@nixpkgs.nixlore.dev> <31775.rc152185657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31775#discussion_r152305997
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/builder.sh b/pkgs/servers/x11/xorg/builder.sh
> @@ -16,22 +16,18 @@ postInstall() {
> [...]
> -                    propagatedNativeBuildInputs="$propagatedNativeBuildInputs $p"
> -                fi
> -            done
> -        fi
> +        for p in "${pkgs[@]}"; do
> +            if test -e $p/lib/pkgconfig/$r.pc; then
> +                echo "  found requisite $r in $p"
> +                propagatedBuildInputs="$propagatedBuildInputs $p"

Heh yeah I did that in cross-elegant originally and just lost it in the backport. Good catch.
