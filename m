From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taffybar: work around repeated arguments bug
Date: Sun, 03 Jun 2018 16:48:06 +0000
Message-ID: <41408.rc192595867@nixpkgs.nixlore.dev>
In-Reply-To: <41408.rc192583056@nixpkgs.nixlore.dev>
References: <41408@nixpkgs.nixlore.dev> <41408.rc192583056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41408#discussion_r192595867
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1049,6 +1049,12 @@ self: super: {
>    # Work around overspecified constraint on github ==0.18.
>    github-backup = doJailbreak super.github-backup;
>  
> +  # Work around large number of repeated arguments
> +  # https://github.com/NixOS/nixpkgs/issues/40013
> +  taffybar = super.taffybar.overrideDerivation (drv: {
> +    strictDeps = true;

Yes!
