From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moon-buggy: init at 1.0.51
Date: Fri, 11 Aug 2017 16:40:34 +0000
Message-ID: <28165.rc132731144@nixpkgs.nixlore.dev>
In-Reply-To: <28165.patch.7350bc481217@nixpkgs.nixlore.dev>
References: <28165@nixpkgs.nixlore.dev> <28165.patch.7350bc481217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28165#discussion_r132731144
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/moon-buggy/default.nix b/pkgs/games/moon-buggy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ];
> +in
> +stdenv.mkDerivation {
> +  inherit (s) name version;
> +  inherit buildInputs;
> +  src = fetchurl {
> +    inherit (s) url sha256;
> +  };

You can actually just inline all attributes instead of using `inherit`. It does not really provide a benefit here. Just add `rec` after `mkDerivation`:

```
stdenv.mkDerivation rec {
```
