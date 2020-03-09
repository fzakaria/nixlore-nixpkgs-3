From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Mon, 09 Mar 2020 12:14:08 +0000
Message-ID: <81833.rc389622131@nixpkgs.nixlore.dev>
In-Reply-To: <81833.rc389591892@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev> <81833.rc389591892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#discussion_r389622131
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/appimage-exec.sh b/pkgs/build-support/appimage/appimage-exec.sh
> @@ -0,0 +1,142 @@
> [...]
> +        ;;
> +  esac
> +  echo "$(basename "$src") is now installed in $out"
> +}
> +
> +apprun() {
> +
> +  eval "$(rahash2 "$APPIMAGE" -j | jq -r '.[] | @sh "SHA256=\(.hash)"')"

I try to do homogeneity here around r2+jq, so despite the way that you can easily change the hash algo, not an immediate interest. But people reading the script to modify would perhaps be more interesting to use rarun2 and others tools in radare2 if they see some subliminal examples around the code ....
