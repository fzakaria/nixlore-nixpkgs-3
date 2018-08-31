From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 31 Aug 2018 12:29:05 +0000
Message-ID: <44086.c417648874@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-417648874
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Thanks for your great feedback!

All the remaining python pkgs tests are now enabled.

What's the right way to run the [tests for django-crispy-forms](https://github.com/NixOS/nixpkgs/blob/8e283dce84fdf8d103107977150741fd5663d097/pkgs/development/python-modules/django-crispy-forms/default.nix#L15)?
I have to make sure not to import sources from both `$PWD` and `$out`, otherwise I get a `py._path.local.LocalPath.ImportMismatchError`.
Another way would be
```
DJANGO_SETTINGS_MODULE=crispy_forms.tests.test_settings pytest $out/lib/python*/site-packages/crispy_forms/tests
```
but that would generate needless `.pytest_cache` files in `$out`.
