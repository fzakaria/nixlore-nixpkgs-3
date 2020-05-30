From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: init at unstable-2020-06-19
Date: Sat, 30 May 2020 06:07:07 +0000
Message-ID: <88821.rc432814643@nixpkgs.nixlore.dev>
In-Reply-To: <88821.rc432504244@nixpkgs.nixlore.dev>
References: <88821@nixpkgs.nixlore.dev> <88821.rc432504244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88821#discussion_r432814643
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64pc/default.nix b/pkgs/games/sm64pc/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ python3 pkg-config ];
> +  buildInputs = [ audiofile SDL2 hexdump ];
> +
> +  inherit baseRom;
> +
> +  makeFlags = [ "VERSION=${region}" ] ++ compileFlags;

Yep. That's why i added the `compileFlags` option in the first place. Personally i like the original camera better, but either way subjective patches different than the original game shouldn't be in the derivation by default IMO
