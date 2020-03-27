From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Fri, 27 Mar 2020 21:11:46 +0000
Message-ID: <82410.rc399539993@nixpkgs.nixlore.dev>
In-Reply-To: <82410@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#discussion_r399539993
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
> @@ -12,11 +12,14 @@
> [...]
> +  version = "unstable-2020-03-18";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "130frig5bznfacqp9jwbshmbqd2xw3ixdspsbkrwsvkdaab7kca7";
> +  src = fetchgit {
> +    url = "https://github.com/GuillaumeDesforges/osqp-python";
> +    rev = "770ecc3b96a94b30344cf3721a2e0771ef5c8259";

```suggestion
    rev = "770ecc3b96a94b30344cf3721a2e0771ef5c8259";
```
```
  fatal: reference is not a tree: 770ecc3b96a94b30344cf3721a2e0771ef5c8259
  Unable to checkout 770ecc3b96a94b30344cf3721a2e0771ef5c8259 from https://github.com/GuillaumeDesforges/osqp-python.
cannot build derivation '/nix/store/z2c2zviawy62qbkzaqx4pbs44xpm4a2m-python2.7-osqp-unstable-2020-03-18.drv': 1 dependencies couldn't be built
```
