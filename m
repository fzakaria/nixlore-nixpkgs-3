From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: init at unstable-2020-06-19
Date: Wed, 27 May 2020 22:25:39 +0000
Message-ID: <88821.rc431477580@nixpkgs.nixlore.dev>
In-Reply-To: <88821.rc431476940@nixpkgs.nixlore.dev>
References: <88821@nixpkgs.nixlore.dev> <88821.rc431476940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88821#discussion_r431477580
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64pc/default.nix b/pkgs/games/sm64pc/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  buildInputs = [ audiofile SDL2 hexdump ];
> +
> +  inherit baseRom;
> +
> +  makeFlags = [ "VERSION=${region}" ] ++ compileFlags;
> +
> +  preBuild = ''
> +    substituteInPlace extract_assets.py --replace "/usr/bin/env python3" "${python3}/bin/python3"

Was not aware of that. Indeed a lot cleaner IMO, I'll do that :+1:
