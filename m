From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.salmon-mail: 3.1.1 -> 3.2.0
Date: Tue, 31 Mar 2020 14:39:30 +0000
Message-ID: <82166.rc400967281@nixpkgs.nixlore.dev>
In-Reply-To: <82166.rc390469186@nixpkgs.nixlore.dev>
References: <82166@nixpkgs.nixlore.dev> <82166.rc390469186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82166#discussion_r400967281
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

Hmm.. Should I try if `__darwinAllowLocalNetworking = true;` fixes build on Darwin?
