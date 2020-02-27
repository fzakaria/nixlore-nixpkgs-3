From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imag: init at 0.10.0
Date: Thu, 27 Feb 2020 08:19:13 +0000
Message-ID: <77362.rc384971009@nixpkgs.nixlore.dev>
In-Reply-To: <77362.patch.15b784f52462@nixpkgs.nixlore.dev>
References: <77362@nixpkgs.nixlore.dev> <77362.patch.15b784f52462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77362#discussion_r384971009
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/imag/default.nix b/pkgs/applications/misc/imag/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
> +
> +  cargoPatches = [ ./cargo-lock.patch ];
> +  cargoSha256 = "11l38wx5hi8a6gk4biqr11i05b0aa3mjphmzh6b8np9ghn0iym58";
> +
> +  checkPhase = ''
> +    cargo test -- \
> +    --skip test_linking

Would be nice to add a comment here, why this is skipped.

As said, in [my CI](https://travis-ci.org/matthiasbeyer/imag/branches) this succeeds, so one might be curious why it is ignored here.
