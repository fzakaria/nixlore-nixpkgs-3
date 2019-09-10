From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libxml2 and libxslt: build against python3 by default
Date: Tue, 10 Sep 2019 09:46:43 +0000
Message-ID: <63174.rc322649355@nixpkgs.nixlore.dev>
In-Reply-To: <63174.patch.121ede49c606@nixpkgs.nixlore.dev>
References: <63174@nixpkgs.nixlore.dev> <63174.patch.121ede49c606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63174#discussion_r322649355
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12524,7 +12524,9 @@ in
>  
>    libxmi = callPackage ../development/libraries/libxmi { };
>  
> -  libxml2 = callPackage ../development/libraries/libxml2 { };
> +  libxml2 = callPackage ../development/libraries/libxml2 {
> +    python3 = if stdenv.isDarwin then python2 else python3;

Passing `python2` via a function argument named `python3` is super confusing. Better to just call the function argument `python`. Even better is to make it work the same on macOS...
