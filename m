From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ibus-engines.rime
Date: Tue, 01 Dec 2020 22:25:23 +0000
Message-ID: <87735.rc533762415@nixpkgs.nixlore.dev>
In-Reply-To: <87735.rc533297728@nixpkgs.nixlore.dev>
References: <87735@nixpkgs.nixlore.dev> <87735.rc533297728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87735#discussion_r533762415
X-GitHub-Login: jtojnar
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

The issue with this is that it steps around the flags we pass to CMake like `cmakeBuildType`. I have opened https://github.com/rime/ibus-rime/pull/112 to allow us to use CMake for everything, including correct paths in the files.
