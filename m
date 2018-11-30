From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Fri, 30 Nov 2018 12:38:07 +0000
Message-ID: <50212.rc237846471@nixpkgs.nixlore.dev>
In-Reply-To: <50212.rc234830067@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev> <50212.rc234830067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#discussion_r237846471
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -66,6 +66,44 @@ rec {
> [...]
> +          "armv6l" = "arm";
> +          "armv7l" = "arm";
> +          "armv7a" = "arm";
> +          "i686" = "i386";
> +          "powerpc64le" = "ppc64";
> +        }.${final.parsed.cpu.name} or final.parsed.cpu.name;
> +
> +      emulator = pkgs: let

Can you move the emulator stuff to its own file?
