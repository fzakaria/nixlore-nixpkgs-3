From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sympow: init at 1.018.1
Date: Thu, 26 Apr 2018 21:35:42 +0000
Message-ID: <38804.rc184538068@nixpkgs.nixlore.dev>
In-Reply-To: <38804.rc184517267@nixpkgs.nixlore.dev>
References: <38804@nixpkgs.nixlore.dev> <38804.rc184517267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38804#discussion_r184538068
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/sympow/default.nix b/pkgs/development/libraries/science/math/sympow/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    install -Dm755 sympow "$out/share/sympow/sympow"
> +    install -D new_data "$out/bin/new_data"
> +
> +    makeWrapper "$out/share/sympow/sympow" "$out/bin/sympow" \
> +      --run 'export SYMPOW_LOCAL="$HOME/.local/share/sympow"' \
> +      --run 'if [ ! -d "$SYMPOW_LOCAL" ]; then
> +        mkdir -p "$SYMPOW_LOCAL" 
> +        cp -r ${placeholder "out"}/share/sympow/* "$SYMPOW_LOCAL"

Yeah, there's no date for it AFAIK. I personally think we shouldn't until 18.09 unless there's a good reason not to, while placeholders are nice it's generally pretty straightforward to work around the recursion in other ways.
