From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: fix build on macOS
Date: Mon, 15 Apr 2019 18:45:02 +0000
Message-ID: <59619.rc275495308@nixpkgs.nixlore.dev>
In-Reply-To: <59619.rc275483928@nixpkgs.nixlore.dev>
References: <59619@nixpkgs.nixlore.dev> <59619.rc275483928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59619#discussion_r275495308
X-GitHub-Login: veprbl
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

@LnL7 We used to upload those to the python bug tracker. But it's done inconsistently with unclear naming and the changes to the patches that we are providing are not very meaningful, so we might be better off maintaining those in our tree.
