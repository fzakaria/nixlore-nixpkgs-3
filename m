From: "assembledev" <assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xilo: init at 2.0.10
Date: Fri, 25 Dec 2026 21:56:09 +0000
Message-ID: <602465.rc5057324142@nixpkgs.nixlore.dev>
In-Reply-To: <602465.patch.eb2d7bd0ed6d@nixpkgs.nixlore.dev>
References: <602465@nixpkgs.nixlore.dev> <602465.patch.eb2d7bd0ed6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602465#discussion_r5057324142
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225215609.GosBpXq8yFtV3XW14ENLopc-q4lJjFTnw2F2YWCLjo4@z>

> diff --git a/pkgs/by-name/xi/xilo/package.nix b/pkgs/by-name/xi/xilo/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  # Client-only build without `xilo serve` and the admin UI.
> +  tags = lib.optionals (!withServer) [ "noserver" ];
> +
> +  # The templ views are generated, not committed; templ comes from go.mod's
> +  # tool directive so its output matches the runtime library it pins.
> +  preBuild = lib.optionalString withServer ''
> +    go tool templ generate

Wouldn't this build `templ` for the target architecture when cross-compiling?
