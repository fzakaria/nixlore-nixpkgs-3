From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Tebreak, minia, last, bx-python, python-lzo
Date: Thu, 19 Dec 2019 06:44:48 +0000
Message-ID: <75900.rc359707313@nixpkgs.nixlore.dev>
In-Reply-To: <75900.patch.4b3112f8a479@nixpkgs.nixlore.dev>
References: <75900@nixpkgs.nixlore.dev> <75900.patch.4b3112f8a479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75900#discussion_r359707313
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1694,6 +1694,8 @@ in {
>  
>    bumps = callPackage ../development/python-modules/bumps {};
>  
> +  bx-python = disabledIf (!isPy3k) (callPackage ../development/python-modules/bx-python { });

move into expression, see other comment. Also explicitly pass top-level packages to avoid python-package additions shadowing them.
```suggestion
  bx-python = callPackage ../development/python-modules/bx-python {
    inherit (pkgs) zlib;
  };
```
