From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python on Nix claims to be manylinux compatible
Date: Fri, 15 Feb 2019 00:44:29 +0000
Message-ID: <18484.c463862375@nixpkgs.nixlore.dev>
In-Reply-To: <18484@nixpkgs.nixlore.dev>
References: <18484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18484#issuecomment-463862375
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you guys think of actually adding `manylinux1` support to Nix-generated Python environments?

I created a derivation which gathers together all the required libraries [here](https://gist.github.com/thomasjm/b0e757213096527faa888cd18b07c182).

I would envision adding an option `enableManylinux1` to `mk-python-derivation.nix` which adds this bundle of libraries to the `LD_LIBRARY_PATH` for the resulting Python binaries. (`python.withPackages` is a thin wrapper around this so you could easily supply the option when setting up a Python env.)

Even without further plumbing, you can use it like this:

```
myWithPackages = f: let packages = f pythonPackages; in
  python.buildEnv.override {
    extraLibs = packages;
    makeWrapperArgs = ["--set" "LD_LIBRARY_PATH" (makeLibraryPath [(callPackage ./manylinux1.nix {}).package])];
  };
```

If there's interest I can put together a PR.
