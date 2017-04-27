From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Shibboleth Service Provider
Date: Thu, 27 Apr 2017 14:43:55 +0000
Message-ID: <25255.rc113714313@nixpkgs.nixlore.dev>
In-Reply-To: <25255.patch.dfcc8dd48c06@nixpkgs.nixlore.dev>
References: <25255@nixpkgs.nixlore.dev> <25255.patch.dfcc8dd48c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25255#discussion_r113714313
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/shibboleth-sp/default.nix b/pkgs/development/libraries/shibboleth-sp/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://git.shibboleth.net/git/cpp-sp.git";
> +    rev = "9ebba5c3a16d03769f436e383e4c4cdaa33f5509";
> +    sha256 = "1b5r4nd098lnjwr2g13f04ycqv5fvbrhpwg6fsdk8xy9cigvfzxj";
> +  };
> +
> +  # Needs pkgconfig to find systemd

You say it wants `systemd` but then I don't see `systemd` in the `buildInputs`. It also seems to build fine without `systemd` on Darwin if I force it to ignore the bogus `apxs` it finds.
