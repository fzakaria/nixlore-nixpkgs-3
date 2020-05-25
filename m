From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Mon, 25 May 2020 09:41:21 +0000
Message-ID: <87814.c633482635@nixpkgs.nixlore.dev>
In-Reply-To: <87814@nixpkgs.nixlore.dev>
References: <87814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87814#issuecomment-633482635
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems now `python3.pkgs.cython` (used by `gtk-doc`) fails. Might have been broken by 1ac5398589916a6a433e845342c9b85c4c52f5dc (cc @Ericson2314), or by a broken revert of https://github.com/NixOS/nixpkgs/pull/86954:

```
❯ nix-build -A python3.pkgs.cython
these derivations will be built:
  /nix/store/7kq52z55dhp44irxcz1j58yvv2x2k13r-python3.7-Cython-0.29.14.drv
building '/nix/store/7kq52z55dhp44irxcz1j58yvv2x2k13r-python3.7-Cython-0.29.14.drv'...
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
/nix/store/8cz3waxwnvqd1mxw3aniiwimr8kvxbsg-python3.7-pkgconfig-1.5.1/nix-support/setup-hook: line 61: export: `NIX_@wrapperName@_TARGET_HOST_@suffixSalt@=1': not a valid identifier
builder for '/nix/store/7kq52z55dhp44irxcz1j58yvv2x2k13r-python3.7-Cython-0.29.14.drv' failed with exit code 1
error: build of '/nix/store/7kq52z55dhp44irxcz1j58yvv2x2k13r-python3.7-Cython-0.29.14.drv' failed
```
