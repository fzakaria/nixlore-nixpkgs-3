From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move ansible to python-modules and use toPythonApplication + ansible related packages
Date: Sun, 24 Feb 2019 22:38:28 +0000
Message-ID: <56323.rc259644842@nixpkgs.nixlore.dev>
In-Reply-To: <56323.patch.300ca8132b30@nixpkgs.nixlore.dev>
References: <56323@nixpkgs.nixlore.dev> <56323.patch.300ca8132b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56323#discussion_r259644842
X-GitHub-Login: dotlambda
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

What's the argument for having different versions available? We usually prefer not do that for Python packages.
