From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CryptScryptKDF: init at 0.010
Date: Sun, 20 Oct 2019 16:14:13 +0000
Message-ID: <71128.rc336785262@nixpkgs.nixlore.dev>
In-Reply-To: <71128.patch.0486eacdbb24@nixpkgs.nixlore.dev>
References: <71128@nixpkgs.nixlore.dev> <71128.patch.0486eacdbb24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71128#discussion_r336785262
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -3451,6 +3451,23 @@ let
> [...]
> +    pname = "Crypt-ScryptKDF";
> +    version = "0.010";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/M/MI/MIK/Crypt-ScryptKDF-0.010.tar.gz";
> +      sha256 = "7d16ee95cce3eb54c174673a7299f4c086fba3ac85f847d0e134feed5f776017";
> +    };
> +    buildInputs = [ ModuleBuild ];
> +    propagatedBuildInputs = [ CryptOpenSSLRandom ];

```suggestion
    propagatedBuildInputs = [ CryptOpenSSLRandom ];
    perlPreHook = "export LD=$CC";
```
to solve Darwin linking issue
