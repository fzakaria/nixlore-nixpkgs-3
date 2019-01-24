From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Thu, 24 Jan 2019 15:07:34 +0000
Message-ID: <54425.rc250642472@nixpkgs.nixlore.dev>
In-Reply-To: <54425@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250642472
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sr-ht/default.nix b/pkgs/applications/version-management/sr-ht/default.nix
> @@ -0,0 +1,31 @@
> +{ python36, callPackage }:
> +
> +# srht officially uses python 3.7, however, we prefer python 3.6
> +# https://lists.sr.ht/~sircmpwn/sr.ht-admins/<20180807190137.GA20634%40miku>
> +# https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249489825
> +
> +let
> +  fakePython = python36.override {

```suggestion
  python = python36.override {
```
