From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Mon, 07 Sep 2020 21:02:13 +0000
Message-ID: <66415.rc484566255@nixpkgs.nixlore.dev>
In-Reply-To: <66415.rc412469828@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.rc412469828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r484566255
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/deliantra/deliantra-maps.nix b/pkgs/games/deliantra/deliantra-maps.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "0zbwzya28s1xpnbrmqkqvfrzns03zdjd8a9w9nk665aif6rw2zbz";
> +  };
> +
> +  phases = ["unpackPhase" "installPhase"];
> +  installPhase = ''
> +    mkdir -p "$out/maps"
> +    export DELIANTRA_DATADIR="$out"
> +    ${deliantra-server}/bin/cfutil --install-maps .

Done.
