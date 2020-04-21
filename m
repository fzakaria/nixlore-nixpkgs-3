From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: init at 2.59c
Date: Tue, 21 Apr 2020 21:54:35 +0000
Message-ID: <76645.rc412518254@nixpkgs.nixlore.dev>
In-Reply-To: <76645.rc412505839@nixpkgs.nixlore.dev>
References: <76645@nixpkgs.nixlore.dev> <76645.rc412505839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76645#discussion_r412518254
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -585,6 +585,12 @@ in
>      stdenv = clangStdenv;
>    };
>  
> +  aflplusplus = callPackage ../tools/security/aflplusplus {
> +    stdenv = clangStdenv;
> +    python = python37;

I'm having to do a bit of archaeology to figure this out, but the readme for the python mutator at the time made specific mention of python 3.7: https://github.com/AFLplusplus/AFLplusplus/blob/939721e2cbcf14f0f9577575c09e16be2ced25fe/python_mutators/README#L4 so I must have assumed some version sensitivity.
