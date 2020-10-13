From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Tue, 13 Oct 2020 12:54:09 +0000
Message-ID: <70177.rc503925915@nixpkgs.nixlore.dev>
In-Reply-To: <70177.rc503668516@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev> <70177.rc503668516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177#discussion_r503925915
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    scfbuild
> +  ];
> +
> +  buildPhase = ''
> +    # Bash reimplementation of helpers/export-svg-font.js

I didn't copypaste, I reimplemented it entirely. The reason why I did that instead of using their scripts is that then we'd have to first package the node stuff too (and I see there's some recursive node-bash-_docker_ calls :-/ ), which is a pain.
