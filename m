From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Tebreak, minia, last, bx-python, python-lzo
Date: Thu, 19 Dec 2019 06:45:24 +0000
Message-ID: <75900.rc359707429@nixpkgs.nixlore.dev>
In-Reply-To: <75900.patch.4b3112f8a479@nixpkgs.nixlore.dev>
References: <75900@nixpkgs.nixlore.dev> <75900.patch.4b3112f8a479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75900#discussion_r359707429
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2930,6 +2932,8 @@ in {
>  
>    python-ctags3 = callPackage ../development/python-modules/python-ctags3 { };
>  
> +  python-lzo = callPackage ../development/python-modules/python-lzo { };

future proof against shadowing
```suggestion
  python-lzo = callPackage ../development/python-modules/python-lzo {
    inherit (pkgs) lzo;
  };
```
