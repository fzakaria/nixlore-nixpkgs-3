From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Mon, 25 Sep 2017 15:25:27 +0000
Message-ID: <24610.rc140809729@nixpkgs.nixlore.dev>
In-Reply-To: <24610.rc110934683@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.rc110934683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r140809729
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
> @@ -43,6 +46,11 @@ rec {
>    pkgs_x86_64_cygwin = allPackages { system = "x86_64-cygwin"; };
>  
>  
> +  assertTrue = bool:
> +    if bool
> +    then pkgs.runCommand "evaluated-to-true" {} "touch $out"
> +    else pkgs.runCommand "evaluated-to-false" {} "false";

Hmm? In a later PR I rewrote the tests the semi-recursive-Nix way.
