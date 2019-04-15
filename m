From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: fix build on macOS
Date: Mon, 15 Apr 2019 18:58:39 +0000
Message-ID: <59619.rc275500439@nixpkgs.nixlore.dev>
In-Reply-To: <59619.rc275483928@nixpkgs.nixlore.dev>
References: <59619@nixpkgs.nixlore.dev> <59619.rc275483928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59619#discussion_r275500439
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -104,6 +104,8 @@ in with passthru; stdenv.mkDerivation {
>      (
>        if isPy35 then
>          ./3.5/python-3.x-distutils-C++.patch
> +      else if isPy37 then
> +        ./3.7/python-3.x-distutils-C++.patch

Ok. Tested a few packages, this can go straight to master since it's broken at the moment.
