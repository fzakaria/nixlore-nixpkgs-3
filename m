From: "blanky0230" <blanky0230@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for tuxedo-keyboard LED backlighting.
Date: Sat, 07 Dec 2019 19:14:17 +0000
Message-ID: <73885.rc355138618@nixpkgs.nixlore.dev>
In-Reply-To: <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev> <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885#discussion_r355138618
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchFromGitHub, kernel, kmod }:
> +
> +# TODO: look at the other kernel modules packages and see if you find improvements to do

That part at `installPhase` seems still a bit off. Creating a directory just to move some artefact away seems redundant. Maybe I could find some way to direclty output the module to `$out/lib/modules/${kernel.modDirVersion}`.
