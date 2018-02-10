From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellDicts: add more dictionaries and some documentation
Date: Sat, 10 Feb 2018 08:28:08 +0000
Message-ID: <34798.rc167392895@nixpkgs.nixlore.dev>
In-Reply-To: <34798.patch.3f9ada02ae73@nixpkgs.nixlore.dev>
References: <34798@nixpkgs.nixlore.dev> <34798.patch.3f9ada02ae73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34798#discussion_r167392895
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
> @@ -230,4 +308,55 @@ in {
> [...]
> +    src = fetchurl {
> +      url = https://mrsatterly.com/computer.dic;
> +      sha256 = "1vzk7cdvcm9r1c6mgxpabrdcpvghdv9mjmnf6iq5wllcif5nsw2b";
> +    };
> +
> +    langInputs = [ en ];
> +
> +    phases = [ "preBuild" "buildPhase" "installPhase" ];

In both cases you set `phases`, why? Should this be improved in `buildDict`?
