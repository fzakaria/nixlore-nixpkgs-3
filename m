From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Tue, 13 Oct 2020 13:33:56 +0000
Message-ID: <70177.rc503955492@nixpkgs.nixlore.dev>
In-Reply-To: <70177.rc503668516@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev> <70177.rc503668516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177#discussion_r503955492
X-GitHub-Login: justinlovinger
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

@fgaz I believe we can install node dependencies with `node2nix` and patch out the `docker` calls, either with `sed` or `patches`.
