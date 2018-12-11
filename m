From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsview: init at 0.99
Date: Tue, 11 Dec 2018 22:58:54 +0000
Message-ID: <51796.rc240824322@nixpkgs.nixlore.dev>
In-Reply-To: <51796.patch.3facb3bf793b@nixpkgs.nixlore.dev>
References: <51796@nixpkgs.nixlore.dev> <51796.patch.3facb3bf793b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51796#discussion_r240824322
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dsview/default.nix b/pkgs/applications/science/electronics/dsview/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    rev = version;
> +    sha256 = "189i3baqgn8k3aypalayss0g489xi0an9hmvyggvxmgg1cvcwka2";
> +};
> +
> +# DSView has special versions of libsigrok and libsigrokdecode that we use here.
> +# They are vendored into the DSView source tree but need to be built differently with different build systems.
> +
> +libsigrokdecode4dsl = stdenv.mkDerivation rec {

You don't provide an option to override `libsigrokdecode4dsl` or `libsigrok4dsl` by defining them in the `let` block. Consider moving them to `top-level/all-packages.nix`.
