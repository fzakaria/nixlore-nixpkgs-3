From: "ahiaao" <ahiaao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.PyLD: fix behavior to terminate generators
Date: Thu, 28 Nov 2019 23:10:04 +0000
Message-ID: <73599.rc351941405@nixpkgs.nixlore.dev>
In-Reply-To: <73599.rc347852632@nixpkgs.nixlore.dev>
References: <73599@nixpkgs.nixlore.dev> <73599.rc347852632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73599#discussion_r351941405
X-GitHub-Login: ahiaao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/PyLD/default.nix b/pkgs/development/python-modules/PyLD/default.nix
> @@ -29,6 +29,13 @@ buildPythonPackage {
>      sha256 = "1bmpz4s6j7by6l45wwxy7dn7hmrhxc26kbx2hbfy41x29vbjg6j9";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/digitalbazaar/pyld/pull/93.diff";

resolved
