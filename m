From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: init at unstable-2019-07-28
Date: Tue, 30 Jul 2019 03:27:48 +0000
Message-ID: <65567.rc308519605@nixpkgs.nixlore.dev>
In-Reply-To: <65567.patch.983c30f5ab3f@nixpkgs.nixlore.dev>
References: <65567@nixpkgs.nixlore.dev> <65567.patch.983c30f5ab3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65567#discussion_r308519605
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  NIX_CFLAGS_COMPILE = "-I${SDL2_ttf}/include/SDL2";
> +
> +  # compilation will fail due to -Werror=format-security
> +  hardeningDisable = [ "format" ];
> +
> +  nativeBuildInputs = [ pkg-config cmake gcc ];

`gcc` already implied you can omit from here and top of file.
