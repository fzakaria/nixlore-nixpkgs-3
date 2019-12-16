From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiorun: init at 2019.11.1
Date: Mon, 16 Dec 2019 22:03:08 +0000
Message-ID: <75797.rc358489636@nixpkgs.nixlore.dev>
In-Reply-To: <75797.patch.0683811d8ff5@nixpkgs.nixlore.dev>
References: <75797@nixpkgs.nixlore.dev> <75797.patch.0683811d8ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75797#discussion_r358489636
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiorun/default.nix b/pkgs/development/python-modules/aiorun/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  checkInputs = [
> +    pytest
> +    pytestcov
> +    uvloop
> +  ];
> +
> +  checkPhase = ''
> +    pytest

```suggestion
    HOME=$TMPDIR pytest
```
```
PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
builder for '/nix/store/lmnxci3xvpp4qkyk0gihcyvvlv1pz4sr-python3.8-aiorun-2019.11.1.drv' failed with exit code 1
error: build of '/nix/store/frd56ynplxvr5c2m728kkl8z2qpasjjd-python3.7-aiorun-2019.11.1.drv', '/nix/store/lmnxci3xvpp4qkyk0gihcyvvlv1pz4sr-python3.8-aiorun-2019.11.1.drv' failed
```
