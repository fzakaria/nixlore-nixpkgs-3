From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] blast: init at 2.10.0
Date: Mon, 23 Dec 2019 12:32:57 +0000
Message-ID: <61430.rc360872667@nixpkgs.nixlore.dev>
In-Reply-To: <61430.patch.43f14e6e98bc@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev> <61430.patch.43f14e6e98bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430#discussion_r360872667
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/blast/default.nix b/pkgs/applications/science/biology/blast/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  hardeningDisable = [ "format" ];
> +
> +  patches = [ ./no_slash_bin.patch ];
> +
> +  postInstall = ''
> +    # BLAST installs some unit test binaries, but several of them cannot be run
> +    # without the corresponding test databases, so clean up
> +    rm -f $out/bin/*_unit_test

These lines should be unnecessary now since without `boost` tests don't get built.
