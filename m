From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Fri, 10 May 2019 03:03:38 +0000
Message-ID: <55812.c491138755@nixpkgs.nixlore.dev>
In-Reply-To: <55812@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#issuecomment-491138755
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, I had to regain context on this.

I think it was wrong to remove the `makeWrapperArgs` stuff in my latest response to your review. (I removed it [here](https://github.com/NixOS/nixpkgs/pull/55812/commits/114980468d1e7d6e9bc1b1d7beed8cbc4acb0f5e#diff-0ed6c44677dab4d3c3f95fe7ef4e8bc9L99).) As a reminder, I had added this code to `mk-python-derivation.nix`:

```
makeWrapperArgs = makeWrapperArgs ++ (lib.optionals manylinux1 [	
  "--set"	
  "LD_LIBRARY_PATH"	
  (lib.makeLibraryPath [(lib.callPackage ./manylinux1.nix {}).package])	
]);
```

The idea is to set `LD_LIBRARY_PATH` in the resulting Python environment so that it contains the `manylinux1` libraries, so that things work at runtime. The way I've been using this is like this:

```
myWithPackages = f: let packages = f pythonPackages; in
  python.buildEnv.override {
    extraLibs = packages;
    manylinux1 = true;
  };

myPythonEnvironment = myWithPackages (ps: [ps.pip])
```

So, in the resulting `myPythonEnvironment`, I can use `pip` to install `manylinux1` wheels.

Thus, I think the missing piece is the change to `mk-python-derivation.nix`. Plus the change to selectively disable `manylinux1` in Python environments. What do you think? I'll clean up this PR to show what I think the final version should be.
