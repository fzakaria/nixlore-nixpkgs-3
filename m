From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: Allow multiple args
Date: Wed, 01 May 2019 05:57:45 +0000
Message-ID: <60559.rc280009936@nixpkgs.nixlore.dev>
In-Reply-To: <60559.rc279989751@nixpkgs.nixlore.dev>
References: <60559@nixpkgs.nixlore.dev> <60559.rc279989751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60559#discussion_r280009936
X-GitHub-Login: JohnAZoidberg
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

Thanks! I tried the function out on its own and it seems to be doing the right things.
