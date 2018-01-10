From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: inits at 4.3.2
Date: Wed, 10 Jan 2018 14:25:12 +0000
Message-ID: <33633.rc160690532@nixpkgs.nixlore.dev>
In-Reply-To: <33633.rc160608174@nixpkgs.nixlore.dev>
References: <33633@nixpkgs.nixlore.dev> <33633.rc160608174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33633#discussion_r160690532
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  src =
> +    if stdenv.system == "x86_64-linux" then

As explained before, this was heavily based off of eclipse's derivation, which makes use of this construct, instead of setting a more specific `meta.platforms`. It's been removed, since it probably is redundant.
