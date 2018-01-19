From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed GHCJS
Date: Fri, 19 Jan 2018 10:22:58 +0000
Message-ID: <34037.rc162585294@nixpkgs.nixlore.dev>
In-Reply-To: <34037.patch.fcc8cae88d54@nixpkgs.nixlore.dev>
References: <34037@nixpkgs.nixlore.dev> <34037.patch.fcc8cae88d54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34037#discussion_r162585294
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -943,4 +943,6 @@ self: super: {
>    # Add support for https://github.com/haskell-hvr/multi-ghc-travis.
>    multi-ghc-travis = self.callPackage ../tools/haskell/multi-ghc-travis { ShellCheck = self.ShellCheck_0_4_6; };
>  
> +  shelly = dontCheck super.shelly;

Has the issue that causes the tests to fail been reported to upstream? If it has, then please add a link to the upstream ticket before that line so that other people can figure out what is going on.
