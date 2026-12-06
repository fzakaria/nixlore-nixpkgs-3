From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] degoog: init at 1.3.0
Date: Sun, 06 Dec 2026 07:09:39 +0000
Message-ID: <598221.rc4815646247@nixpkgs.nixlore.dev>
In-Reply-To: <598221.patch.69650f493e99@nixpkgs.nixlore.dev>
References: <598221@nixpkgs.nixlore.dev> <598221.patch.69650f493e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598221#discussion_r4815646247
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206070939.LMALlIpjGNiZ6IPdm6lYDBWjVOuRxvr6axFvN7H0fKQ@z>

> diff --git a/pkgs/by-name/de/degoog/package.nix b/pkgs/by-name/de/degoog/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    # Built client assets are gitignored, so npm pack omits them; copy them in.
> +    cp -r src/public/. $out/lib/node_modules/degoog/src/public/
> +
> +    # DEGOOG_DATA_DIR must be set, as it otherwise defaults to inside $out and crashes due to being read-only
> +    makeWrapper ${lib.getExe bun} $out/bin/degoog \
> +      --add-flags "run start" \
> +      --chdir $out/lib/node_modules/degoog \
> +      --run 'export DEGOOG_DATA_DIR="''${DEGOOG_DATA_DIR:-''${XDG_DATA_HOME:-$HOME/.local/share}/degoog}"; mkdir -p "$DEGOOG_DATA_DIR"' \

Not sure of best practices to handle this.
