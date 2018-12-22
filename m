From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: add updateScript to passthru
Date: Sat, 22 Dec 2018 22:57:15 +0000
Message-ID: <50983.c449602615@nixpkgs.nixlore.dev>
In-Reply-To: <50983@nixpkgs.nixlore.dev>
References: <50983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50983#issuecomment-449602615
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break `nix-shell maintainers/scripts/update.nix --argstr path python3.pkgs.pygobject3`

No error is printed but if I modify the script, I can see that the `updateScript` from the expression is overridden by the one from this PR:

```
INFO:root:Updating packages...
WARNING:root:Path /home/jtojnar/projects/nixpkgs/pkgs/development/python-modules/pygobject/3.nix: url does not point to PyPI.
INFO:root:Finished updating packages.
INFO:root:0 package(s) updated
```
