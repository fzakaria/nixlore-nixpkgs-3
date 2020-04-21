From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Tue, 21 Apr 2020 20:29:45 +0000
Message-ID: <66415.rc412469595@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r412469595
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/deliantra/deliantra-arch.nix b/pkgs/games/deliantra/deliantra-arch.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "1xzhv48g90hwkzgx9nfjm81ivg6hchkik9ldimi8ijb4j393kvsz";
> +  };
> +
> +  phases = ["unpackPhase" "installPhase"];
> +  installPhase = ''
> +    mkdir -p "$out"
> +    export DELIANTRA_DATADIR="$out"
> +    ${deliantra-server}/bin/cfutil --install-arch .

If it is not very CPU intensive we could just set `hydraPlatforms = []` to build this on the clients itself.
