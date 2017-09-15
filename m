From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.tldr: fix build, add as a top-level package
Date: Fri, 15 Sep 2017 11:22:53 +0000
Message-ID: <29328.rc139124725@nixpkgs.nixlore.dev>
In-Reply-To: <29328.patch.8119e48c2d90@nixpkgs.nixlore.dev>
References: <29328@nixpkgs.nixlore.dev> <29328.patch.8119e48c2d90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29328#discussion_r139124725
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -400,6 +404,14 @@ self: super: {
> [...]
>    thumbnail-plus = dontCheck super.thumbnail-plus;
>    tickle = dontCheck super.tickle;
> +  tldr = super.tldr.override {
> +    shell-conduit = self.shell-conduit.overrideAttrs(oldAttrs: rec {
> +      # shell-conduit determines what commands are available at compile-time, so
> +      # that tldr will not compile unless the shell-conduit it uses is compiled
> +      # with git in its environment.
> +      buildInputs = oldAttrs.buildInputs ++ [ pkgs.git ];

Please use `lib.addBuildTool` to accomplish this instead of `overrideAttrs`.
