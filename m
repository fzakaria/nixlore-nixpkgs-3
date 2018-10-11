From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Teleconsole
Date: Thu, 11 Oct 2018 07:42:44 +0000
Message-ID: <48108.rc224345646@nixpkgs.nixlore.dev>
In-Reply-To: <48108.patch.6327ba8fbd47@nixpkgs.nixlore.dev>
References: <48108@nixpkgs.nixlore.dev> <48108.patch.6327ba8fbd47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48108#discussion_r224345646
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/teleconsole/default.nix b/pkgs/tools/misc/teleconsole/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    license = licenses.asl20;
> +    platforms = platforms.all;
> +    # Builds for Aarch64 not possible in the current release due to
> +    # incompatibilities further up the dependency chain.
> +    # See:
> +    #  - https://github.com/gravitational/teleport/issues/679
> +    #  - https://github.com/kr/pty/issues/27
> +    meta.broken = stdenv.isAarch64;

`meta.broken` -> `broken`

See eval [errors ](https://gist.github.com/GrahamcOfBorg/81ef4648ae0e33b7e9f3120300f17647)
