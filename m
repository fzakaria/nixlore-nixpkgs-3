From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.salmon-mail: 3.1.1 -> 3.2.0
Date: Wed, 11 Mar 2020 07:33:10 +0000
Message-ID: <82166.rc390786382@nixpkgs.nixlore.dev>
In-Reply-To: <82166.rc390469186@nixpkgs.nixlore.dev>
References: <82166@nixpkgs.nixlore.dev> <82166.rc390469186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82166#discussion_r390786382
X-GitHub-Login: jluttine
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

Well, that's weird.. This builds fine on my machine:
```
$ nix-build '<nixpkgs>' -A python37Packages.salmon-mail
/nix/store/p701xnxwrwvhg8pc76m02z29923lgxv1-python3.7-salmon-mail-3.2.0
```
What could cause the difference? Difficult to fix if I'm not able to reproduce..
