From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli: 1.11.162 -> 1.11.185
Date: Fri, 10 Nov 2017 18:38:08 +0000
Message-ID: <31488.rc150307992@nixpkgs.nixlore.dev>
In-Reply-To: <31488.rc150299193@nixpkgs.nixlore.dev>
References: <31488@nixpkgs.nixlore.dev> <31488.rc150299193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31488#discussion_r150307992
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -511,13 +511,13 @@ with pkgs;
> [...]
> +  awscli = callPackage ../tools/admin/awscli { };
>  
>    awsebcli = callPackage ../tools/virtualization/awsebcli {};
>  
>    awslogs = callPackage ../tools/admin/awslogs { };
>  
> -  aws_shell = python2Packages.aws_shell; # Should be moved out of python-packages.nix
> +  aws_shell = callPackage ../tools/admin/aws_shell { };

I agree. This is now changed.
