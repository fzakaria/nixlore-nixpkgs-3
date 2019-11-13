From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LogJournald: init at 0.30
Date: Wed, 13 Nov 2019 08:03:43 +0000
Message-ID: <73279.rc345613461@nixpkgs.nixlore.dev>
In-Reply-To: <73279.patch.4297d9ded0f3@nixpkgs.nixlore.dev>
References: <73279@nixpkgs.nixlore.dev> <73279.patch.4297d9ded0f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73279#discussion_r345613461
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10341,6 +10341,21 @@ let
> [...]
> +    pname = "Log-Journald";
> +    version = "0.30";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/L/LK/LKUNDRAK/Log-Journald-0.30.tar.gz";
> +      sha256 = "55992cf9a1e1fb833f428300525bfa7cf7ed46b83ec414f82a091789b37d08a3";
> +    };
> +    buildInputs = [ ModuleBuild pkgs.pkgconfig pkgs.systemd ];
> +    patches = [ ../development/perl-modules/log-journald-libsystemd.patch ];

assuming you want to replace all instances of libsystemd-journal
```suggestion
    postPatch = ''
      substituteInPlace Log-Journald-0.30/Build.PL \
        --replace "libsystemd-journal" "libsystemd"
    '';
```
