From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nudoku: init at 1.0.0
Date: Mon, 22 Jul 2019 08:35:20 +0000
Message-ID: <65251.rc305729419@nixpkgs.nixlore.dev>
In-Reply-To: <65251.patch.9f163853a413@nixpkgs.nixlore.dev>
References: <65251@nixpkgs.nixlore.dev> <65251.patch.9f163853a413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65251#discussion_r305729419
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nudoku/default.nix b/pkgs/games/nudoku/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    ncurses
> +  ];
> +in
> +stdenv.mkDerivation {
> +  inherit (s) name version;
> +  inherit buildInputs;
> +  src = fetchurl {
> +    inherit (s) url sha256;

```nix
url = "https://github.com/jubalh/nudoku/releases/download/${version}/${pname}-${version}.tar.xz";
sha256 = "0nr2j2z07nxk70s8xnmmpzccxicf7kn5mbwby2kg6aq8paarjm8k";
```

That's fine, but why not `fetchFromGitHub`? Sometimes there's good reasons to not use it (like they supply something extra in the actual releases).
