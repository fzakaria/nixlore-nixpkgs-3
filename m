From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pyshark,pylxd,nsenter}: init
Date: Thu, 09 Apr 2020 17:10:17 +0000
Message-ID: <84793.rc406351563@nixpkgs.nixlore.dev>
In-Reply-To: <84793.patch.d70977dc29e5@nixpkgs.nixlore.dev>
References: <84793@nixpkgs.nixlore.dev> <84793.patch.d70977dc29e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84793#discussion_r406351563
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nsenter/default.nix b/pkgs/development/python-modules/nsenter/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  ] ++ lib.optional (pythonOlder "3.4") [
> +    pathlib
> +  ];
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1jr5592pshzn0ck75xb4f8dmcya8vb7x8byp9j7991fy0g5ihsl7";
> +  };

generally src is listed before inputs
```suggestion

  src = fetchPypi {
    inherit pname version;
    sha256 = "1jr5592pshzn0ck75xb4f8dmcya8vb7x8byp9j7991fy0g5ihsl7";
  };
  
  propagatedBuildInputs = [
    contextlib2
    argparse
    flake8
  ] ++ lib.optional (pythonOlder "3.4") [
    pathlib
  ];

```
