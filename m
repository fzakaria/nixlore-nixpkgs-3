From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Wed, 15 Apr 2020 18:10:47 +0000
Message-ID: <85103.c614195666@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#issuecomment-614195666
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Update

Now it's possible to create a runtime enyvironment where instead of aggregating all values found in `propagateEnv` attributes, `wrapGeneric` gives a single value to an environment variable and symlinks to `$out` all the necessary files from the derivations that propagated this env var.

This practically supersedes `python.withPackages`. In contrast to it, `wrapGeneric` is much more robust as it takes into account every possible environment variable needed according to `propagateEnv` attributes. Thus, without effort, it will take care of GUI related environment variables such as `QT_PLUGIN_PATH` and `XDG_DATA_DIRS` automatically even in python environments. No hooks involved.

Here's how you can create a python environment with `wrapGeneric`:

```nix
  my-python-env = wrapGeneric python3 {
    linkByEnv = {
      # you can use "link" here and that will link only the necessary files
      # to the runtime environment.
      PYTHONPATH = "linkPkg";
    };
    extraPkgs = with python3.pkgs; [
      matplotlib
    ];
    wrapOut = {
      # tells wrapGeneric to add to the wrappers this value for PYTHONPATH.
      # Naturally, this should play along with the values given in
      # linkByEnv.PYTHONPATH.
      PYTHONPATH = "$out/${python3.sitePackages}";
    };
  };
```

I created a similar `test-new-py-env` attribute in `all-packages.nix` which you can test with: 

```
nix-build -A test-new-py-env --show-trace --out-link ./result-test-new-py-env && cat ./result-test-new-py-env/bin/python
```

You can inspect the contents of the `site-packages` directory with:

```
nix-build -A test-new-py-env --show-trace --out-link ./result-test-new-py-env && cat ./result-test-new-py-env/bin/python && xdg-open ./result-test-new-py-env/lib/python3.7/site-packages
```

In that environment you should be able to find all inputs of `python3.pkgs.matplotlib` that propagate the env var `PYTHONPATH`.

Here's a command that illustrates how using `wrapGeneric` fixes https://github.com/NixOS/nixpkgs/issues/25351 :

```
nix-build -A test-new-py-env --show-trace --out-link ./result-test-new-py-env && cat ./result-test-new-py-env/bin/python && ./result-test-new-py-env/bin/python -c "import matplotlib.pyplot as plt; plt.plot([1,2,3],[4,5,6]); plt.show()"
```

https://github.com/NixOS/nixpkgs/issues/39637 should be similarly fixable. @rnhmjoj I know you were interested in this.

Besides improving the "UX" of writing derivations, `wrapGeneric` should be able to supersede a solution to:

- https://github.com/NixOS/nixpkgs/issues/78792 /cc @worldofpeace
- https://github.com/NixOS/nixpkgs/issues/83667 /cc @FRidh

Note:

Most of the latest changes did nothing besides putting `propagateEnv` attributes through out many derivations, I made a few more changes I'd consider sensible not necessarily related to `wrapGeneric`, but necessary in order to make it work right for the derivations I tested against. Anyway, that's a detail - I'm only trying to present a proof of concept. There's much more work yet to be done, especially around making sure the right packages have proper `propagateEnv` attributes set in them, not to mention code review.
