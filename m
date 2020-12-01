From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ibus-engines.rime
Date: Tue, 01 Dec 2020 10:49:53 +0000
Message-ID: <87735.rc533315154@nixpkgs.nixlore.dev>
In-Reply-To: <87735.rc533297728@nixpkgs.nixlore.dev>
References: <87735@nixpkgs.nixlore.dev> <87735.rc533297728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87735#discussion_r533315154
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

The ibus-rime project used a weird mixture of Makefile and cmake.  I choose to use the make build system here.  Therefore I have to patch Makefile.  The other PR used cmake build system and that caused other dirt hacks.  I think using Makefile is cleaner  here.
