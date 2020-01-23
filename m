From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: wrap unconditionally; strip
Date: Thu, 23 Jan 2020 16:05:17 +0000
Message-ID: <78372.rc370209122@nixpkgs.nixlore.dev>
In-Reply-To: <78372.patch.46390974eb6c@nixpkgs.nixlore.dev>
References: <78372@nixpkgs.nixlore.dev> <78372.patch.46390974eb6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78372#discussion_r370209122
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/execline/default.nix b/pkgs/tools/misc/execline/default.nix
> @@ -1,85 +1,49 @@
> [...]
> +    mv examples $doc/share/doc/execline/examples
> +
> +    mv $bin/bin/execlineb $bin/bin/.execlineb-wrapped
>      cc \
>        -O \
>        -Wall -Wpedantic \
> -      -D 'EXECLINEB_PATH()="${execline}/bin/execlineb"' \
> -      -D 'EXECLINE_BIN_PATH()="${execline}/bin"' \

@Profpatsch why are these functions, btw?
