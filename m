From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: init at 0.14.2
Date: Sat, 13 May 2017 15:53:41 +0000
Message-ID: <25760.rc116361138@nixpkgs.nixlore.dev>
In-Reply-To: <25760.patch.a06781877fc7@nixpkgs.nixlore.dev>
References: <25760@nixpkgs.nixlore.dev> <25760.patch.a06781877fc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25760#discussion_r116361138
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fwup/default.nix b/pkgs/tools/misc/fwup/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    ];
> +  propagatedBuildInputs = [ zip unzip mtools dosfstools coreutils ];
> +
> +  # segaults on darwin without
> +  NIX_LDFLAGS = lib.optional stdenv.isDarwin "-F/System/Library/Frameworks";
> +
> +  # stop test runner from switching to BSD utils
> +  preCheck = lib.optional stdenv.isDarwin "sed -i tests/common.sh -e 24,37d";

This should be better a patch. Otherwise it might silently break with an update.
