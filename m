From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotifyd: init at 0.2.4
Date: Sun, 23 Jun 2019 16:47:27 +0000
Message-ID: <55923.rc296489301@nixpkgs.nixlore.dev>
In-Reply-To: <55923.patch.9f91b64c0ee6@nixpkgs.nixlore.dev>
References: <55923@nixpkgs.nixlore.dev> <55923.patch.9f91b64c0ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55923#discussion_r296489301
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0nmi33wvagmasxb59jwhlgdqlh8gfmqgwib16k1wx885qhx9yg30";
> +  };
> +
> +  # buildRustPackage currently seems to have some problems with [replace]
> +  # directives in Cargo files (see #30742 and #47172), so don't use the
> +  # replacement.
> +  cargoPatches = [ ./noavxcrypto.patch ];

spotifyd 0.2.11 was released and doesn't required this https://github.com/marsam/nixpkgs/commit/179aaa85c43
