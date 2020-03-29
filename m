From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.slither-analyzer: fixed dependencies (+1 package)
Date: Sun, 29 Mar 2020 12:32:37 +0000
Message-ID: <82346.rc399791311@nixpkgs.nixlore.dev>
In-Reply-To: <82346.rc397424142@nixpkgs.nixlore.dev>
References: <82346@nixpkgs.nixlore.dev> <82346.rc397424142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82346#discussion_r399791311
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1552,6 +1552,8 @@ in
>  
>    crudini = callPackage ../tools/misc/crudini { };
>  
> +  crytic-compile = with python3Packages; toPythonApplication crytic-compile;

@asymmetric yes but if the author of the PR isn't going to use it like that to begin with, should we then add it just for potential users?
