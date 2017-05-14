From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix git annex: fix sha256 hash
Date: Sun, 14 May 2017 09:37:05 +0000
Message-ID: <25758.rc116376642@nixpkgs.nixlore.dev>
In-Reply-To: <25758.patch.1583e95c5184@nixpkgs.nixlore.dev>
References: <25758@nixpkgs.nixlore.dev> <25758.patch.1583e95c5184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25758#discussion_r116376642
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -62,17 +62,17 @@ self: super: {
>  
>    # The Hackage tarball is purposefully broken, because it's not intended to be, like, useful.
>    # https://git-annex.branchable.com/bugs/bash_completion_file_is_missing_in_the_6.20160527_tarball_on_hackage/
> -  git-annex = ((overrideCabal super.git-annex (drv: {
> +  git-annex = dontCheck (((overrideCabal super.git-annex (drv: {

Please do not disable the tests. `git-annex` is used for manipulating important data and I don't want to distribute a version of the tool that does not pass it's own test suite.
