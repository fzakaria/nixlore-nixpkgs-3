From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.NetServerSSPrefork: init at 0.06pre
Date: Wed, 14 Oct 2020 03:57:20 +0000
Message-ID: <56267.rc504386308@nixpkgs.nixlore.dev>
In-Reply-To: <56267.patch.b156dd9fda45@nixpkgs.nixlore.dev>
References: <56267@nixpkgs.nixlore.dev> <56267.patch.b156dd9fda45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56267#discussion_r504386308
X-GitHub-Login: stigtsp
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

```suggestion
    propagatedBuildInputs = [ DataDump HTTPParserXS NetServer Plack ];
```

Is adding this to `propagatedBuildInputs` for Starman needed?
