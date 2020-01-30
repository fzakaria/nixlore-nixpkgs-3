From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: Add macOS warning patch
Date: Thu, 30 Jan 2020 12:20:54 +0000
Message-ID: <78820.rc372917618@nixpkgs.nixlore.dev>
In-Reply-To: <78820.patch.c0d1f26d42b4@nixpkgs.nixlore.dev>
References: <78820@nixpkgs.nixlore.dev> <78820.patch.c0d1f26d42b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78820#discussion_r372917618
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
> [...]
>      ./absolute-paths.diff
>      ./gettext.git-2336451ed68d91ff4b5ae1acbc1eca30e47a86a9.patch
> +  ]
> +  # HACK: Since this is merely a UX fix, to minimise rebuilds only patch
> +  #       the final library.
> +  #       Remove the entire thing when updating to the next release.
> +  ++ lib.optionals (stdenv.isDarwin && !(lib.hasPrefix "bootstrap" stdenv.name)) [
> +    ./gettext.git-ec0e6b307456ceab352669ae6bccca9702108753.patch

can you use fetchpatch to avoid adding unnecessary files to nixpkgs?
