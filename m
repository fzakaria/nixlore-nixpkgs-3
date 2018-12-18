From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-google-auth: use python36 (#52445)
Date: Tue, 18 Dec 2018 11:27:43 +0000
Message-ID: <52470.rc242500445@nixpkgs.nixlore.dev>
In-Reply-To: <52470.patch.681ec53c926f@nixpkgs.nixlore.dev>
References: <52470@nixpkgs.nixlore.dev> <52470.patch.681ec53c926f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52470#discussion_r242500445
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -622,7 +622,7 @@ in
>  
>    aws-env = callPackage ../tools/admin/aws-env { };
>  
> -  aws-google-auth = pythonPackages.callPackage ../tools/admin/aws-google-auth { };
> +  aws-google-auth = python36Packages.callPackage ../tools/admin/aws-google-auth { };

Use `python3Packages`
```suggestion
  aws-google-auth = python3Packages.callPackage ../tools/admin/aws-google-auth { };
```
