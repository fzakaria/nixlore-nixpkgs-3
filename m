From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move ansible to python-modules and use toPythonApplication + ansible related packages
Date: Mon, 25 Feb 2019 00:42:49 +0000
Message-ID: <56323.rc259651576@nixpkgs.nixlore.dev>
In-Reply-To: <56323.rc259644842@nixpkgs.nixlore.dev>
References: <56323@nixpkgs.nixlore.dev> <56323.rc259644842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56323#discussion_r259651576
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

I added a fix that I would like to see what you think. `ansible` is only exposed in pythonPackages and overridePythonAttrs is used to expose multiple ansible versions as asked. I did the overrides in a seperate file. pkgs/tools/admin/ansible/default.nix
