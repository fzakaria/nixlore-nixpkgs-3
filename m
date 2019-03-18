From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.mysqlclient fails to build
Date: Mon, 18 Mar 2019 13:51:51 +0000
Message-ID: <57263.c473918094@nixpkgs.nixlore.dev>
In-Reply-To: <57263@nixpkgs.nixlore.dev>
References: <57263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57263#issuecomment-473918094
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, apparently `mkPythonDerivation` just hardcodes the path without the ability to override it from the attrset passed to `buildPythonPackage`:

https://github.com/NixOS/nixpkgs/blob/c94f6f22d89668bb0c64db0e77d26f69e27eb395/pkgs/development/interpreters/python/mk-python-derivation.nix#L91

Is that intentional, @FRidh?

Until this is resolved, you can use `pythonPackages.mysqlclient.overrideAttrs (old: {strictDeps = false;})`:
```ShellSession
$ nix build -f . '(with import <nixpkgs> {}; pythonPackages.mysqlclient.overrideAttrs (old: {strictDeps = false;}))'
```
