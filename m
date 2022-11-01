From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Tue, 01 Nov 2022 13:29:19 +0000
Message-ID: <82131.rc1010425562@nixpkgs.nixlore.dev>
In-Reply-To: <82131.patch.66aa02f190d1@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev> <82131.patch.66aa02f190d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r1010425562
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -290,7 +290,11 @@ rec {
> [...]
>      macos    = { execFormat = macho;   families = { inherit darwin; }; name = "darwin"; };
>      ios      = { execFormat = macho;   families = { inherit darwin; }; };
> -    freebsd  = { execFormat = elf;     families = { inherit bsd; }; };
> +    # A tricky thing about FreeBSD is that there is no stable ABI across
> +    # versions. That means that putting in the version as part of the
> +    # config string is paramount.
> +    freebsd12 = { execFormat = elf;     families = { inherit bsd; }; name = "freebsd"; version = 12; };
> +    freebsd13 = { execFormat = elf;     families = { inherit bsd; }; name = "freebsd"; version = 13; };

IIRC Nix's configure script makes a point of stripping version information from system doubles, so it might be impossible to get such a double as `builtins.currentSystem`.
