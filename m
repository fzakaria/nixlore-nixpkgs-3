From: "jerengie" <jerengie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.slither-analyzer: fixed dependencies (+1 package)
Date: Tue, 24 Mar 2020 22:26:17 +0000
Message-ID: <82346.rc397499180@nixpkgs.nixlore.dev>
In-Reply-To: <82346.rc397424142@nixpkgs.nixlore.dev>
References: <82346@nixpkgs.nixlore.dev> <82346.rc397424142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82346#discussion_r397499180
X-GitHub-Login: jerengie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1552,6 +1552,8 @@ in
>  
>    crudini = callPackage ../tools/misc/crudini { };
>  
> +  crytic-compile = with python3Packages; toPythonApplication crytic-compile;

Thanks for this suggestion.
To be honest, I have no idea if users would like to install `crytic-compile` in a standalone way.
But if desired, it is nice to have the opportunity to do so, isn't it?
