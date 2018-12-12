From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsview: init at 0.99
Date: Wed, 12 Dec 2018 08:27:52 +0000
Message-ID: <51796.rc240918182@nixpkgs.nixlore.dev>
In-Reply-To: <51796.rc240824322@nixpkgs.nixlore.dev>
References: <51796@nixpkgs.nixlore.dev> <51796.rc240824322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51796#discussion_r240918182
X-GitHub-Login: bachp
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

I first had separate packages for them but decided to move them into the let block as they are probably not useful outside of dsview. After all they are just custom forks of `libsigrok` and `libsigrokdecode`.

The main reason they are spearate derivations is that they use different build systems.
