From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.tldr: fix build, add as a top-level package
Date: Fri, 15 Sep 2017 11:22:00 +0000
Message-ID: <29328.rc139124590@nixpkgs.nixlore.dev>
In-Reply-To: <29328.patch.8119e48c2d90@nixpkgs.nixlore.dev>
References: <29328@nixpkgs.nixlore.dev> <29328.patch.8119e48c2d90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29328#discussion_r139124590
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -104,6 +104,10 @@ self: super: {
>    # Fix test trying to access /home directory
>    shell-conduit = (overrideCabal super.shell-conduit (drv: {
>      postPatch = "sed -i s/home/tmp/ test/Spec.hs";
> +
> +    # the tests for shell-conduit on Darwin illegitimatey assume non-GNU echo
> +    # see: https://github.com/psibi/shell-conduit/issues/12
> +    doCheck = !pkgs.stdenv.hostPlatform.isDarwin;

It might be possible to remedy this issue by adding `pkgs.coreutils` into `testToolDepends` for this package so that GNU echo is in $PATH. It's not essential ... just an idea.
