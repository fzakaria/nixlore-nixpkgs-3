From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python buildEnv does not work for python packages outside of nixpkgs
Date: Wed, 17 Aug 2016 05:21:04 +0000
Message-ID: <17785.c240316132@nixpkgs.nixlore.dev>
In-Reply-To: <17785@nixpkgs.nixlore.dev>
References: <17785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17785#issuecomment-240316132
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the report @Zer0- .

I've never actually used a `__main__.py` file myself, so there's a good chance I am wrong here, however, I think you're confusing `__main__.py` and `__init__.py`.

You're using `__main__.py` in which case you want to execute a module, and thus you need to use the `-m` flag when calling `python`.

Second, in your `__main__.py` you want to import from `trivial.application`. If there is no `__init__.py` inside your package that contains `import trivial.application` there is no way it can find that module.

If you make those changes, and also set `doCheck = false;` in the build expression of your package (unrelated issue) it will work.

EDIT: made a fix as I mixed a `__main__.py` with a `__init__.py`
