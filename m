From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sun, 05 Aug 2018 15:44:59 +0000
Message-ID: <44446.rc207740562@nixpkgs.nixlore.dev>
In-Reply-To: <44446.patch.cdb3e689f6b3@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.patch.cdb3e689f6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207740562
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -20,45 +20,45 @@ let
> [...]
>    ];
>  
>    meta = with stdenv.lib; {
>      homepage = https://matrix.org;
>      description = "Matrix reference homeserver";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ ralith roblabla ekleog ];
> +    maintainers = [ maintainers.ralith maintainers.roblabla ];

Why did you change this?
