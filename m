From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tahoe-lafs: 1.13.0 -> unstable-2019-04-08
Date: Wed, 10 Apr 2019 13:43:21 +0000
Message-ID: <59258.rc273965810@nixpkgs.nixlore.dev>
In-Reply-To: <59258.patch.def4f044c93c@nixpkgs.nixlore.dev>
References: <59258@nixpkgs.nixlore.dev> <59258.patch.def4f044c93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59258#discussion_r273965810
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-subunit/default.nix b/pkgs/development/python-modules/python-subunit/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "1.3.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1fsw8rsn1s3nklx06mayrg5rn2zbky6wwjc5z07s7rf1wjzfs1wn";
> +  };
> +
> +  checkPhase = "true"; # tests require internet

```suggestion
  # tests require internet
  doCheck = false;
```
