From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-steam-integration: init at 0.7.2
Date: Wed, 03 Jan 2018 20:46:35 +0000
Message-ID: <33051.rc159523445@nixpkgs.nixlore.dev>
In-Reply-To: <33051.r86486717@nixpkgs.nixlore.dev>
References: <33051@nixpkgs.nixlore.dev> <33051.r86486717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33051#discussion_r159523445
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/linux-steam-integration.nix b/pkgs/games/steam/linux-steam-integration.nix
> @@ -0,0 +1,80 @@
> [...]
> +      Steam games run better on Linux. In a nutshell, LSI automatically applies
> +      various workarounds to get games working, and fixes long standing bugs in
> +      both games and the client
> +    '';
> +    homepage = https://github.com/solus-project/linux-steam-integration;
> +    license = licenses.lgpl21;
> +    maintainers = [ maintainers.etu ];
> +    platforms = platforms.linux;

Should be `platforms = [ "x86_64-linux" ];`. 
`stdenv.lib.platforms.linux` includes mips and arm arches where steam does not run.
