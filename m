From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 22:27:04 +0000
Message-ID: <54425.rc249593629@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r194779062@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r194779062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249593629
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sr-ht/git.nix b/pkgs/applications/version-management/sr-ht/git.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchgit, fetchPypi, buildPythonApplication
> +, srht, redis, pygit2
> +, python }:
> +
> +let
> +  redis_2 = redis.overrideAttrs (oldAttrs: rec {

```suggestion
  redis_2 = redis.overridePythonAttrs (oldAttrs: rec {
```
You should also use `python.override { packageOverrides = self: super: { ... }; }` and this overriding is probably best done in `default.nix`.
