From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Initialize python pyviz stack and intake
Date: Sun, 24 Feb 2019 16:40:13 +0000
Message-ID: <56303.rc259629291@nixpkgs.nixlore.dev>
In-Reply-To: <56303.patch.f6719efd836c@nixpkgs.nixlore.dev>
References: <56303@nixpkgs.nixlore.dev> <56303.patch.f6719efd836c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56303#discussion_r259629291
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -754,6 +760,10 @@ in {
>  
>    python-sql = callPackage ../development/python-modules/python-sql { };
>  
> +  python-snappy = callPackage ../development/python-modules/python-snappy {
> +    snappy = pkgs.snappy;

```suggestion
    inherit (pkgs) snappy;
```
