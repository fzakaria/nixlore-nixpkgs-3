From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hg-evolve: enable doCheck
Date: Thu, 05 Mar 2020 23:31:48 +0000
Message-ID: <81320.rc388626228@nixpkgs.nixlore.dev>
In-Reply-To: <81320.patch.e69cb99d847a@nixpkgs.nixlore.dev>
References: <81320@nixpkgs.nixlore.dev> <81320.patch.e69cb99d847a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81320#discussion_r388626228
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hg-evolve/default.nix b/pkgs/development/python-modules/hg-evolve/default.nix
> @@ -13,7 +14,9 @@ buildPythonPackage rec {
>      sha256 = "08bjrgxv8zrrz5xxydzkjl4a8cw3g62nmzfnvdzxxcrf1c96qw76";
>    };
>  
> -  doCheck = false;
> +  buildInputs = [
> +    mercurial
> +  ];

this is likely not what you want.

The mercurial executables are available during build, but using the python module will probably not have that.... so you need to patch sources so it shells out to the mercurial tooling.
