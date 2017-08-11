From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moon-buggy: init at 1.0.51
Date: Fri, 11 Aug 2017 16:38:56 +0000
Message-ID: <28165.rc132730826@nixpkgs.nixlore.dev>
In-Reply-To: <28165.patch.7350bc481217@nixpkgs.nixlore.dev>
References: <28165@nixpkgs.nixlore.dev> <28165.patch.7350bc481217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28165#discussion_r132730826
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/moon-buggy/default.nix b/pkgs/games/moon-buggy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  inherit (s) name version;
> +  inherit buildInputs;
> +  src = fetchurl {
> +    inherit (s) url sha256;
> +  };
> +
> +  meta = {
> +    inherit (s) version;

`version` is not an valid attribute here.
