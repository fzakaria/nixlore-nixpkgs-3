From: "odi" <odi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mps-youtube 0.2.6 -> 0.2.7.1
Date: Fri, 16 Sep 2016 10:45:23 +0000
Message-ID: <18657.rc79145767@nixpkgs.nixlore.dev>
In-Reply-To: <18657.rc79143393@nixpkgs.nixlore.dev>
References: <18657@nixpkgs.nixlore.dev> <18657.rc79143393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18657#discussion_r79145767
X-GitHub-Login: odi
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

The problem here is that there are multiple failures in the tests. First the permission problem which is discussed in #12591. This will be fixed by the lines below and second the error which is mentioned in the comment with doCheck. So this is the error which raises.

The preCheck is not necessary if doCheck = false but it is necessary if it is not.
