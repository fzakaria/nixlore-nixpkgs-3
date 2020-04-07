From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pam: init at 1.8.4
Date: Tue, 07 Apr 2020 03:27:39 +0000
Message-ID: <84544.rc404514058@nixpkgs.nixlore.dev>
In-Reply-To: <84544.patch.d60191172216@nixpkgs.nixlore.dev>
References: <84544@nixpkgs.nixlore.dev> <84544.patch.d60191172216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84544#discussion_r404514058
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3097,6 +3097,10 @@ in {
>  
>    oyaml = callPackage ../development/python-modules/oyaml { };
>  
> +  pam = callPackage ../development/python-modules/pam {
> +    pam = pkgs.pam;

Could also be written as:

```suggestion
    inherit (pkgs) pam;
```
