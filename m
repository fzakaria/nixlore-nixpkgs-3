From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix git annex: fix sha256 hash
Date: Sun, 14 May 2017 18:43:53 +0000
Message-ID: <25758.rc116387731@nixpkgs.nixlore.dev>
In-Reply-To: <25758.rc116376642@nixpkgs.nixlore.dev>
References: <25758@nixpkgs.nixlore.dev> <25758.rc116376642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25758#discussion_r116387731
X-GitHub-Login: changlinli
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

Fair enough I'll try to give it a whack sometime today. The test suite isn't finding the git-annex-shell binary to test with
