From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Tue, 01 Nov 2022 15:34:57 +0000
Message-ID: <82131.rc1010574899@nixpkgs.nixlore.dev>
In-Reply-To: <82131.rc1010425562@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev> <82131.rc1010425562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r1010574899
X-GitHub-Login: Ericson2314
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

You and @alyssais should work that out :) I am not sure what is more correct. If what we have is more correct, that is fine with me we can worry about native compilation later! :D

(i.e. `system`s that `builtins.currentSystem` would never produce are not a problem for cross compilation only,)
