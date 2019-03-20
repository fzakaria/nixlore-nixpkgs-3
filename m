From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonPackage sets LANG unconditionally
Date: Wed, 20 Mar 2019 16:32:55 +0000
Message-ID: <57911.c474917206@nixpkgs.nixlore.dev>
In-Reply-To: <57911@nixpkgs.nixlore.dev>
References: <57911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57911#issuecomment-474917206
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>At present, this locale does not appear to exist on NixOS (unstable).

Quite sure this is due to https://github.com/NixOS/nixpkgs/issues/57974, and we should fix that.

> When developing Python modules, it's natural to use nix-shell, which (because buildPythonPackage inherits this LANG) changes the locale from the developer's normal one.

`nix-shell` is supposed to create an environment that resembles the `nix-build` environment as much as possible. Therefore, that can indeed change your locale settings.

> Is this necessary for all Python packages or just the interpreter? 

It is needed for a significant amount of Python 3 packages. At first I was hesitant to including this in `buildPythonPackage`, but especially now with Python 3.7 I think it should.

> Why is it sufficient for this to happen at build time and not at runtime too?

By default `stdenv.mkDerivation` exports `C` locale, but as mentioned many packages on Python 3 require a UTF-8 locale. Users typically have a UTF-8 language during run-time already.

> Is it OK for nix-shell to alter the developer's LANG

Yes, it should resemble the build environment. If you only want to use a tool/environment (e.g. using `nix-shell -p`) then use `nix run` instead.
