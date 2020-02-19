From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.scikits-odes: 2.4.0-9-g93075ae -> 2.6.1
Date: Wed, 19 Feb 2020 16:35:38 +0000
Message-ID: <80540.rc381394359@nixpkgs.nixlore.dev>
In-Reply-To: <80540.patch.fb17ac37863e@nixpkgs.nixlore.dev>
References: <80540@nixpkgs.nixlore.dev> <80540.patch.fb17ac37863e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80540#discussion_r381394359
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14398,8 +14398,6 @@ in
>  
>    sundials = callPackage ../development/libraries/sundials { };

@flokli perhaps in order to ~~avoid merge conflicts~~ get a little bit rid of python2 dependence and so this PR will play along better with #79864  , maybe we should switch the python version of `sundials` uses _here_ instead of in #79864?

```suggestion
  sundials = callPackage ../development/libraries/sundials {
    python = python3;
  };
```
