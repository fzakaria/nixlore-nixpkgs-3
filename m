From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildPythonPackage` does not seem to propagate inputs passed via directory
Date: Tue, 24 Mar 2015 19:31:47 +0000
Message-ID: <6955.c85660367@nixpkgs.nixlore.dev>
In-Reply-To: <6955@nixpkgs.nixlore.dev>
References: <6955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6955#issuecomment-85660367
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to expand a bit: if I do `nix-build` in the `foo` directory it produces a `result` with the following structure:

```
foo> tree result
result
├── lib
│   └── python2.7
│       └── site-packages
│           ├── foo
│           │   ├── foo.py
│           │   ├── foo.pyc
│           │   ├── __init__.py
│           │   └── __init__.pyc
│           ├── foo-0.0.1-py2.7.egg-info
│           │   ├── dependency_links.txt
│           │   ├── PKG-INFO
│           │   ├── SOURCES.txt
│           │   └── top_level.txt
│           └── python2.7-foo-nix-python-propagated-native-build-inputs.pth
└── nix-support
    └── propagated-native-build-inputs

6 directories, 10 files
```

So, it clearly seems to be _building_ the package correctly. However, doing a `nix-shell --pure` in the `bar` directory produces an environment which does not contain a reference to `foo`.

What I would think would happen (but doesn't seem to be) is something like:
- The package `../foo` is listed as a `buildInput`, so its expression (`../foo/default.nix`) gets built.
- This results in a directory `/nix/store/somehash123-python2.7-foo`
- The `buildPythonPackage` function appends `/lib/python2.7/site-packages` to that result, and adds that to the `PYTHONPATH`, so `PYTHONPATH` contains `/nix/store/somehash123-python2.7-foo/lib/python2.7/site-packages` (along with some other paths).
- Then, the `setup.py` for `bar` gets run, and everything works! :dancer: 

So, what part of that understanding is incorrect? :(
