From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.slither-analyzer: fixed dependencies (+1 package)
Date: Sun, 29 Mar 2020 12:31:05 +0000
Message-ID: <82346.rc399791146@nixpkgs.nixlore.dev>
In-Reply-To: <82346.rc397424142@nixpkgs.nixlore.dev>
References: <82346@nixpkgs.nixlore.dev> <82346.rc397424142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82346#discussion_r399791146
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1552,6 +1552,8 @@ in
>  
>    crudini = callPackage ../tools/misc/crudini { };
>  
> +  crytic-compile = with python3Packages; toPythonApplication crytic-compile;

@jerengie it will still be available under `python3Packages`, so it can still be installed, just not from the top-level namespace.

@FRidh the manual does say though:

> A distinction is made between applications and libraries, however, sometimes a package is used as both. In this case the package is added as a library to `python-packages.nix` and as an application to `all-packages.nix`.
