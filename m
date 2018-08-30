From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perl: Text-Unaccent: fixup build
Date: Thu, 30 Aug 2018 05:50:32 +0000
Message-ID: <45768.rc213910478@nixpkgs.nixlore.dev>
In-Reply-To: <45768.patch.3c3b8a4843de@nixpkgs.nixlore.dev>
References: <45768@nixpkgs.nixlore.dev> <45768.patch.3c3b8a4843de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45768#discussion_r213910478
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16575,6 +16575,7 @@ let
>        url = mirror://cpan/authors/id/L/LD/LDACHARY/Text-Unaccent-1.08.tar.gz;
>        sha256 = "0avk50kia78kxryh2whmaj5l18q2wvmkdyqyjsf6kwr4kgy6x3i7";
>      };
> +    patches = [ ../development/perl-modules/Text-Unaccent-vprintf.patch ];

You could also set this without a patch: `NIX_CFLAGS_COMPILE = [ "-DHAS_VPRINTF" ];`
