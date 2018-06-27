From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Upstream PLIST handling
Date: Wed, 27 Jun 2018 21:51:31 +0000
Message-ID: <42669.rc198652842@nixpkgs.nixlore.dev>
In-Reply-To: <42669.patch.337b58950b9f@nixpkgs.nixlore.dev>
References: <42669@nixpkgs.nixlore.dev> <42669.patch.337b58950b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42669#discussion_r198652842
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -175,4 +175,52 @@ rec {
> [...]
> +  toPLIST = x: ''
> +    <?xml version="1.0" encoding="UTF-8"?>
> +    <!DOCTYPE plist PUBLIC "-//Apple Computer//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
> +    <plist version="1.0">
> +  '' + pprExpr "" x
> +     + "\n</plist>";
> +
> +  pprExpr = ind: x: with builtins;

The `pprX` definitions should go into a `let` definition at the start of `toPlist`, and the `ppr` prefixes can be removed.
