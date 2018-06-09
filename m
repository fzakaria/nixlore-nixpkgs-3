From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.iproute2mac: init at 1.2.1
Date: Sat, 09 Jun 2018 20:59:57 +0000
Message-ID: <41768.rc194238880@nixpkgs.nixlore.dev>
In-Reply-To: <41768.rc194238578@nixpkgs.nixlore.dev>
References: <41768@nixpkgs.nixlore.dev> <41768.rc194238578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41768#discussion_r194238880
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/iproute2mac/default.nix b/pkgs/os-specific/darwin/iproute2mac/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "iproute2mac";
> +    rev = "v${version}";
> +    sha256 = "1n6la7blbxza2m79cpnywsavhzsdv4gzdxrkly4dppyidjg6jy1h";
> +  };
> +
> +  buildInputs = [ python ];
> +
> +  __impureHostDeps = [

For reference, these are the only prefixes that this works for unless this is overridden in nix.conf with `allowed-impure-host-deps`. 
https://github.com/NixOS/nix/blob/e7cb2847ab1cec48eac6a86c56885b3f0df76275/src/libstore/globals.cc#L22

This is used to open up the build sandbox when sandboxing is enabled, allowing builds to open up arbitrary paths would be a security concern.
