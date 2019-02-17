From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotifyd: init at 0.2.4
Date: Sun, 17 Feb 2019 02:46:32 +0000
Message-ID: <55923.rc257485623@nixpkgs.nixlore.dev>
In-Reply-To: <55923.patch.9f91b64c0ee6@nixpkgs.nixlore.dev>
References: <55923@nixpkgs.nixlore.dev> <55923.patch.9f91b64c0ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55923#discussion_r257485623
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Spotifyd";
> +    repo = "spotifyd";
> +    rev = "v${version}";
> +    sha256 = "0nmi33wvagmasxb59jwhlgdqlh8gfmqgwib16k1wx885qhx9yg30";
> +  };
> +
> +  cargoPatches = [ ./noavxcrypto.patch ];

I comment with why this was needed could be helpful to future you or other maintainers.
