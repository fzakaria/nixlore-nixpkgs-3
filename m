From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Thu, 16 Aug 2018 18:42:38 +0000
Message-ID: <45013.rc210701583@nixpkgs.nixlore.dev>
In-Reply-To: <45013.rc210698374@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev> <45013.rc210698374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#discussion_r210701583
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9169,7 +9169,16 @@ with pkgs;
>  
>    ffcast = callPackage ../tools/X11/ffcast { };
>  
> -  fflas-ffpack = callPackage ../development/libraries/fflas-ffpack {};
> +  fflas-ffpack = callPackage ../development/libraries/fflas-ffpack {
> +    blas = if stdenv.isDarwin then {

As always, please add a comment about the purpose of the `linkName` attribute. Otherwise these things tend to stay around forever even after nobody uses them anymore because nobody knows what it was good for.
