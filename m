From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 16:52:37 +0000
Message-ID: <78772.rc372504823@nixpkgs.nixlore.dev>
In-Reply-To: <78772.r350238184@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.r350238184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372504823
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    repo = "scs-python";
> +    rev = "f02abdc0e2e0a5851464e30f6766ccdbb19d73f0"; # scs v2.1.1, need to choose commit manually
> +    sha256 = "174b5s7cwgrn1m55jlrszdl403zhpzc4yl9acs6kjv9slmg1mmjr";
> +  };
> +
> +  prePatch = ''
> +    cp -r ${scs.src}/* ./scs
> +  '';

or
```
  sourceRoot = "source/src";
```
