From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-cli: move to pythonPackages, add to home-assistant
Date: Wed, 17 Oct 2018 12:37:59 +0000
Message-ID: <48596.rc225908775@nixpkgs.nixlore.dev>
In-Reply-To: <48596.patch.d3657f676638@nixpkgs.nixlore.dev>
References: <48596@nixpkgs.nixlore.dev> <48596.patch.d3657f676638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48596#discussion_r225908775
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8784,7 +8784,7 @@ with pkgs;
>  
>    sparse = callPackage ../development/tools/analysis/sparse { };
>  
> -  speedtest-cli = callPackage ../tools/networking/speedtest-cli { };
> +  speedtest-cli = with pythonPackages; toPythonApplication speedtest-cli;

```suggestion
  speedtest-cli = with python3Packages; toPythonApplication speedtest-cli;
```
