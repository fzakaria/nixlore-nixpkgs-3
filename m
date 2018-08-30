From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: convention for attributes names
Date: Thu, 30 Aug 2018 22:22:52 +0000
Message-ID: <45822.rc214198961@nixpkgs.nixlore.dev>
In-Reply-To: <45822.patch.e5124b0f7571@nixpkgs.nixlore.dev>
References: <45822@nixpkgs.nixlore.dev> <45822.patch.e5124b0f7571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45822#discussion_r214198961
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1074,4 +1074,5 @@ Following rules are desired to be respected:
>  * Make sure libraries build for all Python interpreters.
>  * By default we enable tests. Make sure the tests are found and, in the case of libraries, are passing for all interpreters. If certain tests fail they can be disabled individually. Try to avoid disabling the tests altogether. In any case, when you disable tests, leave a comment explaining why.
>  * Commit names of Python libraries should reflect that they are Python libraries, so write for example `pythonPackages.numpy: 1.11 -> 1.12`.
> -
> +* Attribute names in `python-packages.nix` should be normalized according to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names).
> +  This means that characters should be converted to lowercase and `.` and `_` should be replaced by a single `-` (Foo_Bar.baz -> foo-bar-baz)

Period is missing. I'd prefer using "instead of" or "→" instead of "->". Maybe use `Foo__Bar.baz` as example.
