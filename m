From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reuse: init at 0.3.4
Date: Tue, 19 Mar 2019 22:56:29 +0000
Message-ID: <57851.rc267129968@nixpkgs.nixlore.dev>
In-Reply-To: <57851.patch.42b9c165d31a@nixpkgs.nixlore.dev>
References: <57851@nixpkgs.nixlore.dev> <57851.patch.42b9c165d31a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57851#discussion_r267129968
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5227,6 +5227,11 @@ in
>  
>    rescuetime = callPackage ../applications/misc/rescuetime { };
>  
> +  reuse = callPackage ../tools/package-management/reuse {
> +    inherit (python3Packages) 
> +      buildPythonApplication debian pygit2 pytest jinja2;

Please use `python3(Packages)` as argument instead.
