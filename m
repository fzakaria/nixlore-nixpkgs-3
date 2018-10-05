From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black: 18.6b4 -> 18.9b0
Date: Fri, 05 Oct 2018 13:51:36 +0000
Message-ID: <47914.c427373071@nixpkgs.nixlore.dev>
In-Reply-To: <47914@nixpkgs.nixlore.dev>
References: <47914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47914#issuecomment-427373071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47914&attempt_id=34ebe994-d28b-4e8b-9db4-729d3640a053)

Attempted: python36Packages.black, python36Packages.pyls-black

Partial log (click to expand)
```
            py36=config["py36"],
            pyi=config["pyi"],
>           skip_string_normalization=config["skip_string_normalization"],
        )
E       TypeError: from_configuration() missing 1 required keyword-only argument: 'skip_numeric_underscore_normalization'

/nix/store/843qjw57mvp2g2n3lpabxjk76kwl6jg7-python3.6-pyls-black-0.2.1/lib/python3.6/site-packages/pyls_black/plugin.py:49: TypeError
====================== 9 failed, 2 passed in 0.42 seconds ======================
builder for '/nix/store/npjby99q72gxz0ljvgbraqfy08sh6r4r-python3.6-pyls-black-0.2.1.drv' failed with exit code 1
error: build of '/nix/store/npjby99q72gxz0ljvgbraqfy08sh6r4r-python3.6-pyls-black-0.2.1.drv' failed
```
