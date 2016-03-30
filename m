From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make virtualenv use pythonFull, not python
Date: Wed, 30 Mar 2016 18:09:15 +0000
Message-ID: <7134.c203560100@nixpkgs.nixlore.dev>
In-Reply-To: <7134@nixpkgs.nixlore.dev>
References: <7134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7134#issuecomment-203560100
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never really use `virtualenv` so I got curious what the issues really are about.

```
nix-shell -p python35Packages.virtuallenv python35Packages.toolz

[nix-shell:] virtualenv testenv
Using base prefix '/nix/store/ln2cn6g6rf116vaq1fgngaqzpzfq495x-python3-3.5.1'
New python executable in testenv/bin/python3.5m
Also creating executable in testenv/bin/python
Installing setuptools, pip, wheel...done.

[nix-shell:] source test/bin/activate

(testenv)[nix-shell:] python3 -c "import toolz; print(toolz.__version__)"
0.7.4
```

Clearly, the `testenv` is not entirely separated from the `nix-shell` and it's easy to understand why: we've added the package to `$PYTHONPATH`.

The question is now whether this is an issue. To me it seems more like a feature; `nix-shell` can already be used to obtain isolation. This gives us instead the possibility to add already packaged packages to an environment, although, of course, this won't work with a `requirements.txt` or so.

To get back to the issue here. We can use `pythonFull`, e.g. by just adding all the modules as `propagatedBuildInputs` to `pythonPackages.virtualenv`. It seems like an easy fix to me. What do you say?
