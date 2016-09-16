From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages: pafy 0.5.0 -> 0.5.2
Date: Fri, 16 Sep 2016 07:29:51 +0000
Message-ID: <18635.rc79118212@nixpkgs.nixlore.dev>
In-Reply-To: <18635.patch.03eb5317656b@nixpkgs.nixlore.dev>
References: <18635@nixpkgs.nixlore.dev> <18635.patch.03eb5317656b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18635#discussion_r79118212
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -28490,15 +28490,16 @@ in modules // {
>  
>    mps-youtube = buildPythonPackage rec {
>      name = "mps-youtube-${version}";
> -    version = "0.2.6";
> +    version = "0.2.7.1";
>  
>      disabled = (!isPy3k);
> +    doCheck = false;

if you disable the tests, please include a comment in the expression stating why.
