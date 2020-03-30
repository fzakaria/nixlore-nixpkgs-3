From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.salmon-mail: 3.1.1 -> 3.2.0
Date: Mon, 30 Mar 2020 03:33:01 +0000
Message-ID: <82166.rc399909846@nixpkgs.nixlore.dev>
In-Reply-To: <82166.rc390469186@nixpkgs.nixlore.dev>
References: <82166@nixpkgs.nixlore.dev> <82166.rc390469186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82166#discussion_r399909846
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/salmon-mail/default.nix b/pkgs/development/python-modules/salmon-mail/default.nix
> @@ -1,22 +1,22 @@
> [...]
> +  checkInputs = [ jinja2 mock ];
> +  propagatedBuildInputs = [ chardet dnspython lmtpd python-daemon six click ];
>  
>    # The tests use salmon executable installed by salmon itself so we need to add
>    # that to PATH
>    checkPhase = ''
> -    PATH=$out/bin:$PATH nosetests .
> +    PATH=$out/bin:$PATH python setup.py test

I'll come in as a neutral third party and say this builds just fine on my machine as well:
```
[4 built, 7 copied (2.1 MiB), 0.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/82166
2 package built:
python37Packages.salmon-mail python38Packages.salmon-mail
```
That said, the OfBorg build is failing on Darwin:
```
 start explode localhost
EXPLODE!
Relay: <Relay to (localhost:0)>
error: Test failed: <unittest.runner.TextTestResult run=147 errors=0 failures=1>
builder for '/nix/store/dwdzz3r1j5abi09g48x6mhf5r406gy4r-python3.7-salmon-mail-3.2.0.drv' failed with exit code 1
```
