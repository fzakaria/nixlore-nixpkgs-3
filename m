From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ec2-instance-connect-cli: init at 1.0.0
Date: Wed, 07 Apr 2021 17:47:06 +0000
Message-ID: <66466.rc608866441@nixpkgs.nixlore.dev>
In-Reply-To: <66466.patch.27ced7ddbd72@nixpkgs.nixlore.dev>
References: <66466@nixpkgs.nixlore.dev> <66466.patch.27ced7ddbd72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66466#discussion_r608866441
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -808,6 +808,8 @@ in
>  
>    dpt-rp1-py = callPackage ../tools/misc/dpt-rp1-py { };
>  
> +  ec2-instance-connect-cli = python3Packages.callPackage ../tools/security/ec2-instance-connect-cli { };

There's a sort of agreement that using `callPackage` in `all-packages.nix` is better vs this method. This would require importing `python3Packages` inside the expression.
