From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move ansible to python-modules and use toPythonApplication + ansible related packages
Date: Sun, 24 Feb 2019 22:39:43 +0000
Message-ID: <56323.rc259644890@nixpkgs.nixlore.dev>
In-Reply-To: <56323.rc259644842@nixpkgs.nixlore.dev>
References: <56323@nixpkgs.nixlore.dev> <56323.rc259644842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56323#discussion_r259644890
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -912,6 +912,18 @@ in {
>  
>    allpairspy = callPackage ../development/python-modules/allpairspy { };
>  
> +  inherit (callPackage ../development/python-modules/ansible { })
> +    ansible
> +    ansible_2_5
> +    ansible_2_6
> +    ansible_2_7;

No reason. I would prefer a single version too. The issue is that `all-packages.nix` needs to have multiple versions of ansible. What would you suggest?
