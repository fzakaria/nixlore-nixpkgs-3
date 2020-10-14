From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.NetServerSSPrefork: init at 0.06pre
Date: Wed, 14 Oct 2020 23:38:47 +0000
Message-ID: <56267.rc505072217@nixpkgs.nixlore.dev>
In-Reply-To: <56267.rc504386308@nixpkgs.nixlore.dev>
References: <56267@nixpkgs.nixlore.dev> <56267.rc504386308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56267#discussion_r505072217
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16737,7 +16755,7 @@ let
>      };
>      buildInputs = [ LWP ModuleBuildTiny TestRequires TestTCP ];
>      nativeBuildInputs = stdenv.lib.optional stdenv.isDarwin shortenPerlShebang;
> -    propagatedBuildInputs = [ DataDump HTTPParserXS NetServer Plack ];
> +    propagatedBuildInputs = [ DataDump HTTPParserXS NetServer Plack NetServerSSPrefork ];

Yes; see the PR description. This is an optional dependency of Starman which previously wasn't included, and if you tried to use the feature that this is used for, Starman would crash.
