From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/scripts/update-python-libraries: support fetchFromGitHub
Date: Tue, 02 Jun 2020 10:02:14 +0000
Message-ID: <41149.rc433762868@nixpkgs.nixlore.dev>
In-Reply-To: <41149.patch.8088ebbf735b@nixpkgs.nixlore.dev>
References: <41149@nixpkgs.nixlore.dev> <41149.patch.8088ebbf735b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41149#discussion_r433762868
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20811,7 +20811,7 @@ with pkgs;
>  
>    nix-pin = callPackage ../tools/package-management/nix-pin { };
>  
> -  nix-prefetch-github = callPackage ../build-support/nix-prefetch-github {};
> +  nix-prefetch-github = with python3.pkgs; toPythonApplication nix-prefetch-github;

By the way we also have [nix-prefetch](https://github.com/msteen/nix-prefetch), which can handle a lot more.
