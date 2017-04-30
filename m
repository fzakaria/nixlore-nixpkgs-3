From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rtv: 1.14.1 -> 1.15.1
Date: Sun, 30 Apr 2017 10:08:52 +0000
Message-ID: <25207.c298223272@nixpkgs.nixlore.dev>
In-Reply-To: <25207@nixpkgs.nixlore.dev>
References: <25207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25207#issuecomment-298223272
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's the trace:
```
$ nix-build -A rtv --show-trace
error: while evaluating the attribute ‘buildInputs’ of the derivation ‘rtv-1.15.1’ at /home/freddy/Code/libraries/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:56:3:
while evaluating the attribute ‘buildInputs’ of the derivation ‘python2.7-vcrpy-1.10.5’ at /home/freddy/Code/libraries/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:56:3:
while evaluating the attribute ‘propagatedBuildInputs’ of the derivation ‘python2.7-yarl-0.8.1’ at /home/freddy/Code/libraries/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:56:3:
while evaluating ‘getOutput’ at /home/freddy/Code/libraries/nixpkgs/lib/attrsets.nix:450:23, called from undefined position:
while evaluating ‘getCrossDrv’ at /home/freddy/Code/libraries/nixpkgs/pkgs/stdenv/generic/default.nix:135:21, called from undefined position:
while evaluating ‘callPackageWith’ at /home/freddy/Code/libraries/nixpkgs/lib/customisation.nix:95:35, called from /home/freddy/Code/libraries/nixpkgs/pkgs/top-level/python-packages.nix:14485:15:
while evaluating ‘makeOverridable’ at /home/freddy/Code/libraries/nixpkgs/lib/customisation.nix:54:24, called from /home/freddy/Code/libraries/nixpkgs/lib/customisation.nix:99:8:
while evaluating anonymous function at /home/freddy/Code/libraries/nixpkgs/pkgs/development/python-modules/multidict/default.nix:1:1, called from /home/freddy/Code/libraries/nixpkgs/lib/customisation.nix:56:12:
while evaluating ‘makeOverridable’ at /home/freddy/Code/libraries/nixpkgs/lib/customisation.nix:54:24, called from /home/freddy/Code/libraries/nixpkgs/pkgs/development/python-modules/multidict/default.nix:11:4:
while evaluating anonymous function at /home/freddy/Code/libraries/nixpkgs/pkgs/development/interpreters/python/build-python-package.nix:20:1, called from /home/freddy/Code/libraries/nixpkgs/lib/customisation.nix:56:12:
while evaluating ‘makeOverridable’ at /home/freddy/Code/libraries/nixpkgs/lib/customisation.nix:54:24, called from /home/freddy/Code/libraries/nixpkgs/pkgs/development/interpreters/python/build-python-package.nix:37:4:
while evaluating anonymous function at /home/freddy/Code/libraries/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:11:1, called from /home/freddy/Code/libraries/nixpkgs/lib/customisation.nix:56:12:
multidict-2.1.4 not supported for interpreter python2.7
```

Might want to consider using `python3` for this package anyway.
