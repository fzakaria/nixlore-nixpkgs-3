From: "tw-360vier" <tw-360vier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ftp: init at 1.4.0
Date: Fri, 07 Jul 2017 09:45:00 +0000
Message-ID: <27177.rc126109138@nixpkgs.nixlore.dev>
In-Reply-To: <27177.rc125942875@nixpkgs.nixlore.dev>
References: <27177@nixpkgs.nixlore.dev> <27177.rc125942875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27177#discussion_r126109138
X-GitHub-Login: tw-360vier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-ftp/default.nix b/pkgs/development/tools/git-ftp/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  # fixupPhase is needed for manpages
> +  phases = ["unpackPhase" "installPhase" "fixupPhase"];
> +
> +  installPhase = ''
> +    make install${lib.optionalString (!stdenv.isDarwin) "-all"} prefix=$out
> +  '';
> +
> +  buildInputs = lib.optionals (!stdenv.isDarwin) [pandoc man-db];

man-db builds only on `platforms.linux` and i thought since there is no man-db there is no point in building the man pages on Darwin.
