From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yoda: 1.6.5 -> 1.6.6, provide version with ROOT
Date: Mon, 03 Apr 2017 07:44:20 +0000
Message-ID: <24583.rc109355604@nixpkgs.nixlore.dev>
In-Reply-To: <24583.rc109354837@nixpkgs.nixlore.dev>
References: <24583@nixpkgs.nixlore.dev> <24583.rc109354837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24583#discussion_r109355604
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/yoda/default.nix b/pkgs/development/libraries/physics/yoda/default.nix
> @@ -1,17 +1,17 @@
> [...]
> -    sha256 = "1i8lmj63cd3qnxl9k2cb1abap2pirhx7ffinm834wbpy9iszwxql";
> +    sha256 = "088xx4q6b03bnj6xg5189m8wsznhal8aj3jk40sbj24idm4jl5yg";
>    };
>  
>    pythonPath = []; # python wrapper support
>  
> -  buildInputs = with python2Packages; [ python numpy matplotlib makeWrapper ];
> +  buildInputs = with python2Packages; [ python numpy matplotlib root makeWrapper ];

ROOT adds 433 mb to closure and the only practical reason to enable it is to have root2yoda and yoda2root utilities. The reverse dependencies of YODA don't care about those. So yoda-with-root is for using interactively when user need those extra conversion utilities (most often you don't need those, actually).
