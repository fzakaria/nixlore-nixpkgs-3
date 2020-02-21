From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imag: init at 0.10.0
Date: Fri, 21 Feb 2020 15:07:25 +0000
Message-ID: <77362.rc382632116@nixpkgs.nixlore.dev>
In-Reply-To: <77362.rc382591147@nixpkgs.nixlore.dev>
References: <77362@nixpkgs.nixlore.dev> <77362.rc382591147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77362#discussion_r382632116
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/imag/default.nix b/pkgs/applications/office/imag/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  buildInputs = [ openssl pkg-config ]
> +      ++ lib.optional stdenv.isDarwin Security;
> +
> +  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
> +
> +  cargoPatches = [ ./cargo-lock.patch ];

You mean me, not Matthew. Yes, I consider checking it in for the next release in the release branch (not in the master branch though).

A patch release is pending (not sure though when I want to release it), I could add the Cargo.lock to the patchset release!
