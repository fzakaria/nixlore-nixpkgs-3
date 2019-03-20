From: "glasserc" <glasserc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonPackage sets LANG unconditionally
Date: Wed, 20 Mar 2019 21:53:02 +0000
Message-ID: <57911.c475043108@nixpkgs.nixlore.dev>
In-Reply-To: <57911@nixpkgs.nixlore.dev>
References: <57911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57911#issuecomment-475043108
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, it should resemble the build environment. If you only want to use a tool/environment (e.g. using `nix-shell -p`) then use `nix run` instead.

Specifically, I'm using [pypi2nix](https://github.com/garbas/pypi2nix) to generate derivations for the dependencies for a Python project I'm developing, and then using `nix-shell requirements.nix` to produce an environment that has all of them. This isn't exactly "the build environment" because I'm actually looking for a development environment, but it's not exactly `nix-shell -p` either.

Using `nix run` is an effective workaround but I'm not crazy about it because of https://github.com/NixOS/nix/issues/2020.

I think you've answered the question in this issue and even provided a workaround, so I'm going to close the issue. Just to restate what I understood the answer to be:

- Python packages rely on having a UTF-8 locale in order to function correctly. We set this at build time to make sure that these packages function correctly at build time. Users can set whatever non-UTF-8 locale they like at runtime and break their packages, but that's not our responsibility -- our responsibility is to ensure the package builds correctly.
- We set C.UTF-8 because it's a locale that we know will be UTF-8. In principle it would be possible to use whatever UTF-8 locale we happen to be in, but the code to implement this would be much more work.

> By default `stdenv.mkDerivation` exports C locale

I couldn't find where this happens in the code, and I'm having difficulty proving it empirically. For example, if I do the same command using a derivation defined using `stdenv.mkDerivation`, I get different results:
```
> nix-shell '<nixpkgs>' -A hello --command locale
LANG=en_US.UTF-8
LC_CTYPE="en_US.UTF-8"
LC_NUMERIC="en_US.UTF-8"
LC_TIME="en_US.UTF-8"
LC_COLLATE="en_US.UTF-8"
LC_MONETARY="en_US.UTF-8"
LC_MESSAGES="en_US.UTF-8"
LC_PAPER="en_US.UTF-8"
LC_NAME="en_US.UTF-8"
LC_ADDRESS="en_US.UTF-8"
LC_TELEPHONE="en_US.UTF-8"
LC_MEASUREMENT="en_US.UTF-8"
LC_IDENTIFICATION="en_US.UTF-8"
LC_ALL=
```
