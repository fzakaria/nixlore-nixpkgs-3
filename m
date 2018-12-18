From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adoptopenjdk: autogenerate sources + add support for aarch64
Date: Tue, 18 Dec 2018 14:02:23 +0000
Message-ID: <52454.rc242547066@nixpkgs.nixlore.dev>
In-Reply-To: <52454.patch.23859991e90a@nixpkgs.nixlore.dev>
References: <52454@nixpkgs.nixlore.dev> <52454.patch.23859991e90a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52454#discussion_r242547066
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py b/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
> @@ -0,0 +1,69 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell --pure -i python3 -p python3 -p python3Packages.requests

```suggestion
#!nix-shell --pure -i python3 -p "python3.withPackages (ps: with ps; [ requests ])"
```
