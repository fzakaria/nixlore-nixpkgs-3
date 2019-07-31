From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ls4: init at 1.0
Date: Wed, 31 Jul 2019 09:11:53 +0000
Message-ID: <65619.rc309115771@nixpkgs.nixlore.dev>
In-Reply-To: <65619.patch.479011b30148@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev> <65619.patch.479011b30148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619#discussion_r309115771
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  mkdir -p $out/bin
> +  cp ls4 $out/bin
> +  '';
> +
> +  src = fetchFromGitHub {
> +    owner = "quickbeam123";
> +    repo = "ls4";
> +    rev = "0293895817ede193277b321a38226abdfdf75bef";

Please either use ``v${version}`` as revision to match your ``version`` or set ``version`` to ``unstable-2019-07-31`` to match ``0293895817ede193277b321a38226abdfdf75bef``.
