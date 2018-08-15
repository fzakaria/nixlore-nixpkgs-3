From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Wed, 15 Aug 2018 12:05:06 +0000
Message-ID: <45061.rc210246900@nixpkgs.nixlore.dev>
In-Reply-To: <45061.patch.1022c3c25a16@nixpkgs.nixlore.dev>
References: <45061@nixpkgs.nixlore.dev> <45061.patch.1022c3c25a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45061#discussion_r210246900
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-annex-adapter/default.nix b/pkgs/development/python-modules/git-annex-adapter/default.nix
> @@ -22,9 +22,12 @@ buildPythonPackage rec {
>        --replace "'git-annex'" "'${git-annex}/bin/git-annex'"
>    '';
>  
> -  # TODO: Remove for next version
>    patches = [
>      ./not-a-git-repo-testcase.patch
> +    (fetchpatch {

Please add a comment explaining the reason for the patch and a link to upstream. Would also be nice for the other patches.
