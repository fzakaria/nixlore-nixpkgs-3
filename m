From: "stubbedev" <stubbedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xilo: init at 2.0.10
Date: Sat, 26 Dec 2026 06:26:58 +0000
Message-ID: <602465.rc5059203595@nixpkgs.nixlore.dev>
In-Reply-To: <602465.rc5057324142@nixpkgs.nixlore.dev>
References: <602465@nixpkgs.nixlore.dev> <602465.rc5057324142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602465#discussion_r5059203595
X-GitHub-Login: stubbedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Yes, this was an issue, I now use the nixpkgs templ, instead of running it via go tool.
