From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ibus-engines.rime
Date: Wed, 02 Dec 2020 01:26:57 +0000
Message-ID: <87735.rc533834666@nixpkgs.nixlore.dev>
In-Reply-To: <87735.rc533297728@nixpkgs.nixlore.dev>
References: <87735@nixpkgs.nixlore.dev> <87735.rc533297728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87735#discussion_r533834666
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +  dontUseCmakeConfigure = true;
> +
> +  prePatch = ''
> +    substituteInPlace Makefile \
> +       --replace 'cmake' 'cmake -DRIME_DATA_DIR=${brise}/share/rime-data'

Great. So this will be resolved in next ibus-rime release.
