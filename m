From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ftp: init at 1.4.0
Date: Thu, 06 Jul 2017 16:01:02 +0000
Message-ID: <27177.rc125942875@nixpkgs.nixlore.dev>
In-Reply-To: <27177.patch.14f208344542@nixpkgs.nixlore.dev>
References: <27177@nixpkgs.nixlore.dev> <27177.patch.14f208344542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27177#discussion_r125942875
X-GitHub-Login: Mic92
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

Can you add a comment, why darwin does not support `pandoc` and `man-db` here? How is `man-db` used in the build process?
