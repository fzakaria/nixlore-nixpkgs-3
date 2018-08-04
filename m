From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various elementary necessaries
Date: Sat, 04 Aug 2018 21:09:28 +0000
Message-ID: <44471.rc207719507@nixpkgs.nixlore.dev>
In-Reply-To: <44471.patch.5d95f474d885@nixpkgs.nixlore.dev>
References: <44471@nixpkgs.nixlore.dev> <44471.patch.5d95f474d885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44471#discussion_r207719507
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1456,6 +1456,10 @@ with pkgs;
>  
>    parallel-rust = callPackage ../tools/misc/parallel-rust { };
>  
> +  scour = callPackage ../tools/graphics/scour {
> +    inherit (python.pkgs) buildPythonApplication fetchPypi six;

I would move this inside the package expression, it will make it easier to override python.
