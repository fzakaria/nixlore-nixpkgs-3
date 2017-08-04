From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Fri, 04 Aug 2017 00:19:10 +0000
Message-ID: <27672.rc131288990@nixpkgs.nixlore.dev>
In-Reply-To: <27672.patch.2493454e13c2@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev> <27672.patch.2493454e13c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#discussion_r131288990
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
> @@ -88,35 +89,39 @@ fi
> [...]
> +#        if [ "${i:0:3}" = -L/ ]; then
> +#            extraAfter+=("$i")
> +#        else
> +#            extraAfter+=("-largs" "$i")
> +#        fi
> +#    done
> +#    export NIX_LDFLAGS_SET=1
> +#fi

Hmm not sure why we're keeping this
