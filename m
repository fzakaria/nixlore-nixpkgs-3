From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 22:27:59 +0000
Message-ID: <54425.rc249593774@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r194779062@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r194779062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249593774
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sr-ht/git.nix b/pkgs/applications/version-management/sr-ht/git.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +let
> +  redis_2 = redis.overrideAttrs (oldAttrs: rec {
> +    inherit (oldAttrs) pname;
> +    version = "2.10.6";
> +
> +    src = fetchPypi {
> +      inherit pname version;

```suggestion
      inherit version;
```
