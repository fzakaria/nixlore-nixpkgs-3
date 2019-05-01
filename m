From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: Allow multiple args
Date: Wed, 01 May 2019 01:26:57 +0000
Message-ID: <60559.rc279989751@nixpkgs.nixlore.dev>
In-Reply-To: <60559.patch.7c3d7521f0d3@nixpkgs.nixlore.dev>
References: <60559@nixpkgs.nixlore.dev> <60559.patch.7c3d7521f0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60559#discussion_r279989751
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -29,75 +32,76 @@ patchShebangs() {
> [...]
> +                  timestamp=$(mktemp)
> +                  touch -r "$f" "$timestamp"
> +                  sed -i -e "1 s|.*|#\!$escapedInterpreterLine|" "$f"
> +                  touch -r "$timestamp" "$f"
> +                  rm "$timestamp"
> +              fi
> +          fi
> +      done < <(find "$dir" -type f -perm -0100 -print0)

Could you just put ```find "$@"``` here? I think that could be more efficient
