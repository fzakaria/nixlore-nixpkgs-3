From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump django-contrib, django-hijack, django-hijack-admin
Date: Sun, 20 Jan 2019 09:59:42 +0000
Message-ID: <54328.rc249271880@nixpkgs.nixlore.dev>
In-Reply-To: <54328.patch.ed4bf383a8bf@nixpkgs.nixlore.dev>
References: <54328@nixpkgs.nixlore.dev> <54328.patch.ed4bf383a8bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54328#discussion_r249271880
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-hijack-admin/default.nix b/pkgs/development/python-modules/django-hijack-admin/default.nix
> @@ -2,28 +2,36 @@
> [...]
>    checkPhase = ''
>      runHook preCheck
> +
> +    # we have to do a little bit of tinkering to convince the tests to run against the installed package, not the
> +    # source directory
> +    mkdir testbase
> +    pushd testbase
> +    cp ../runtests.py .

```suggestion
    mv ../runtests.py .
```
