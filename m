From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: 4.0.12 -> 4.2.5
Date: Sun, 05 Apr 2020 10:01:04 +0000
Message-ID: <84320.rc403678238@nixpkgs.nixlore.dev>
In-Reply-To: <84320.rc403670015@nixpkgs.nixlore.dev>
References: <84320@nixpkgs.nixlore.dev> <84320.rc403670015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84320#discussion_r403678238
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
> @@ -16,7 +16,7 @@ buildPythonPackage rec {
>  
>    # arch doesn't report frequency is the same way
>    # tests segfaults on darwin https://github.com/giampaolo/psutil/issues/1715
> -  doCheck = stdenv.isDarwin || stdenv.isx86_64;
> +  doCheck = if stdenv.isDarwin then false else stdenv.isx86_64;

For psutil tests don't work on darwin see: https://github.com/NixOS/nixpkgs/pull/82524
