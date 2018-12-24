From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snscrape: init at 0.1.3
Date: Mon, 24 Dec 2018 10:02:27 +0000
Message-ID: <52758.rc243808462@nixpkgs.nixlore.dev>
In-Reply-To: <52758.patch.e0ce23e0fde4@nixpkgs.nixlore.dev>
References: <52758@nixpkgs.nixlore.dev> <52758.patch.e0ce23e0fde4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52758#discussion_r243808462
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22816,6 +22816,8 @@ in
>  
>    snapraid = callPackage ../tools/filesystems/snapraid { };
>  
> +  snscrape = python3Packages.callPackage ../development/python-modules/snscrape { };

```suggestion
   snscrape = with python3Packages; toPythonApplication snscrape;
```
