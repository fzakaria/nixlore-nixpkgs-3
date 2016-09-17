From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mps-youtube 0.2.6 -> 0.2.7.1
Date: Sat, 17 Sep 2016 12:18:13 +0000
Message-ID: <18657.rc79282877@nixpkgs.nixlore.dev>
In-Reply-To: <18657.rc79143393@nixpkgs.nixlore.dev>
References: <18657@nixpkgs.nixlore.dev> <18657.rc79143393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18657#discussion_r79282877
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -28490,15 +28490,25 @@ in modules // {
> [...]
> 
>      disabled = (!isPy3k);
> 
> +    # disabled due to error in loading unittest
> +    # don't know how to make test from: <mps_youtube. ...>
> +    doCheck = false;
> +
> +    # before check create a directory and redirect XDG_CONFIG_HOME to it

Its good to include possible fixes, even when the tests are disabled after all. Perhaps after a package update the tests can be enabled again and then this change can be useful.
