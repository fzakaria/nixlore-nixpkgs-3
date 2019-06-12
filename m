From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp: init at 2019.06.11
Date: Wed, 12 Jun 2019 00:12:37 +0000
Message-ID: <62978.rc292706092@nixpkgs.nixlore.dev>
In-Reply-To: <62978.patch.8fb4a6a55588@nixpkgs.nixlore.dev>
References: <62978@nixpkgs.nixlore.dev> <62978.patch.8fb4a6a55588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62978#discussion_r292706092
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/amp/default.nix b/pkgs/applications/editors/amp/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "amp";
> +    rev = "2c88e82a88ada8a5fd2620ef225192395a4533a2";
> +    sha256 = "0ha1xiabq31s687gkrnszf3zc7b3sfdl79iyg5ygbc49mzvarp8c";
> +  };
> +
> +  cargoSha256 = "1bvj2zg19ak4vi47vjkqlybz011kn5zq1j7zznr76zrryacw4lz1";
> +
> +  buildInputs = [ openssl pkgconfig python3 xorg.libxcb cmake libgit2 ];

`cmake` and `pkgconfig` should be in `nativeBuildInputs` instead of `buildInputs`.
