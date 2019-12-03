From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.progressbar2: Fix
Date: Tue, 03 Dec 2019 15:16:39 +0000
Message-ID: <74867.rc353238650@nixpkgs.nixlore.dev>
In-Reply-To: <74867.rc352931179@nixpkgs.nixlore.dev>
References: <74867@nixpkgs.nixlore.dev> <74867.rc352931179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74867#discussion_r353238650
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/progressbar2/default.nix b/pkgs/development/python-modules/progressbar2/default.nix
> @@ -25,7 +25,7 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      rm -r tests/__pycache__
> -    rm tests/*.pyc
> +    find tests -name "*.pyc" | xargs -r rm
>    '';

I don't recall what this was for now unfortunately (doh). But, if this could be removed, why would the build have failed and this have fixed it for @Pamplemousse ?
