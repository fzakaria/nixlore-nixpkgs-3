From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LogJournald: init at 0.30
Date: Wed, 13 Nov 2019 08:01:14 +0000
Message-ID: <73279.rc345612647@nixpkgs.nixlore.dev>
In-Reply-To: <73279.patch.4297d9ded0f3@nixpkgs.nixlore.dev>
References: <73279@nixpkgs.nixlore.dev> <73279.patch.4297d9ded0f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73279#discussion_r345612647
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10341,6 +10341,21 @@ let
>      };
>    };
>  
> +  LogJournald = buildPerlModule {
> +    pname = "Log-Journald";
> +    version = "0.30";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/L/LK/LKUNDRAK/Log-Journald-0.30.tar.gz";

allow for bot to update
```suggestion
      url = "mirror://cpan/authors/id/L/LK/LKUNDRAK/Log-Journald-${version}.tar.gz";
```
