From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: init at unstable-2020-06-19
Date: Wed, 27 May 2020 22:04:42 +0000
Message-ID: <88821.rc431469285@nixpkgs.nixlore.dev>
In-Reply-To: <88821.rc431464506@nixpkgs.nixlore.dev>
References: <88821@nixpkgs.nixlore.dev> <88821.rc431464506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88821#discussion_r431469285
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64pc/default.nix b/pkgs/games/sm64pc/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    rev = "c18e70f44eaf628f5795002c29166bbfc4835238";
> +    sha256 = "1vjk5g3jkrv21hwv13c7qf1disdv486sx6inn073ijx7g63hyzag";
> +  };
> +
> +  nativeBuildInputs = [ python3 pkg-config ];
> +  buildInputs = [ audiofile SDL2 hexdump ];
> +
> +  inherit compileFlags baseRom;

Ah, i thought i had to inherit it when i wanted to use it. I'll remove that.
