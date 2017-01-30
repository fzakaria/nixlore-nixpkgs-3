From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add a script that "diffs" nix environment generations
Date: Mon, 30 Jan 2017 22:25:48 +0000
Message-ID: <22156.rc98556945@nixpkgs.nixlore.dev>
In-Reply-To: <22156@nixpkgs.nixlore.dev>
References: <22156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22156#discussion_r98556945
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/nix-diff.sh b/maintainers/scripts/nix-diff.sh
> @@ -0,0 +1,71 @@
> [...]
> +nix-store -q --references "$dirB" | sort > "$versB"
> +
> +in=$(comm -3 -1 "$versA" "$versB")
> +temp_make
> +eval add=$(temp_name)
> +[ -n "$DEBUG" ] && echo DEBUG: "add=$add" >&2
> +sed -r 's:^[^-]*-(.*)$:\1+:' <(echo "$in") \
> +    | grep -v env-manifest.nix \

This only works for imperative user profiles (nix-env), perhaps the script name should reflect that?
