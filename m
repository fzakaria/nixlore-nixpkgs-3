From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-tikz: init at 0.4.6
Date: Thu, 14 Mar 2019 10:30:15 +0000
Message-ID: <57583.rc265504655@nixpkgs.nixlore.dev>
In-Reply-To: <57583.patch.be4f84414eb4@nixpkgs.nixlore.dev>
References: <57583@nixpkgs.nixlore.dev> <57583.patch.be4f84414eb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57583#discussion_r265504655
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4556,6 +4556,10 @@ in {
>  
>    sphinxcontrib-spelling = callPackage ../development/python-modules/sphinxcontrib-spelling { };
>  
> +  sphinxcontrib-tikz = callPackage ../development/python-modules/sphinxcontrib-tikz {
> +    texLive = pkgs.texlive.combine { inherit (pkgs.texlive) scheme-small standalone pgfplots; };

```suggestion
    texlive = pkgs.texlive.combine { inherit (pkgs.texlive) scheme-small standalone pgfplots; };
```
