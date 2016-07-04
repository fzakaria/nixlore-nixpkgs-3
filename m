From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: setuptools namespaces are broken (give collisions)
Date: Mon, 04 Jul 2016 15:16:37 +0000
Message-ID: <2412.c230312178@nixpkgs.nixlore.dev>
In-Reply-To: <2412@nixpkgs.nixlore.dev>
References: <2412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2412#issuecomment-230312178
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Namespaces do seem to work when using `python.buildEnv`.
```
$ nix-shell -E 'with import <nixpkgs> {}; with pkgs; (python.withPackages (ps: [ps.logilab-constraint])).env' --command "python -c 'import logilab.common; print(logilab.common)'" --pure                                                                    
<module 'logilab.common' from '/nix/store/pdypsn4vjpkmnqlx8dxcn5lvdfkll691-python-2.7.11-env/lib/python2.7/site-packages/logilab/common/__init__.pyc'> 
```
`nix-shell` always sets `PYTHONPATH`. Where is this implemented?

In https://github.com/NixOS/nixpkgs/pull/16672 I proposed using `buildEnv` more often and getting rid of `PYTHONPATH` when possible.
