From: "trevorcook" <trevorcook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix utilities not passing command line arguments to derivations that use lib.setFunctionArgs
Date: Tue, 19 Nov 2019 15:56:10 +0000
Message-ID: <73765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73765
X-GitHub-Login: trevorcook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


**Problem**

`nix-shell` and `nix-build` seem to ignore function arguments set with `lib.setFunctionArgs`, so they do not provide command line arguments to derivations defined using the function. If those utilities were to respect `lib.setFunctionArgs`,  I could write an enhanced `callPackage` which would automatically provide both command line and calling site overrides.

**To Reproduce**

I have listed a simple nix expression labeled "`repl.nix`", below. It contains six derivations I use to call an underlying package function, `my-pkg-f`. Here, `my-pkg-f`, represents a package and the 6 other `my-pkg-` derivations represent ways they might be included into `<nixpkgs>`.

The package has a `shellHook` that echos its input attribute, `"name"`, and it also installs a script which does the same. I show the result of trying to override the `"name"` attribute through command line calls to `nix-shell`. Both the `shellHook` and `nix-build` installed script behave the same, but I only list calls to `nix-shell` here.

Calls to the first two derivations, `my-pkg-0` and `my-pkg-1`, show the baseline of `callPackages`. `my-pkg-0` uses the default name defined by `my-pkg-f`, and `my-pkg-1` uses the `callPackage` extra argument option passed to it. Neither override arguments, because neither of them are actually functions.

    > nix-shell --argstr name "cmd-arg" -A my-pkg-0 ./repl.nix
    hello my-pkg-f
    > nix-shell --argstr name "cmd-arg" -A my-pkg-1 ./repl.nix
    hello my-pkg-1

The command for `my-pkg-2` shows that I am able to override `"name"` when the expression is a function that explicitly gives a default.

    > nix-shell --argstr name "cmd-arg" -A my-pkg-2 ./repl.nix
    hello cmd-arg

Finally, the call to `my-pkg-3` shows that the argument must be explicitly mentioned--defining a function with `{...}` does not catch the command line argument.

    > nix-shell --argstr name "cmd-arg" -A my-pkg-3 ./repl.nix
    hello my-pkg-f

Its not nice to have to explicitly re-name function arguments at the `callPackages` call site when I want the arguments to be modifiable on the command line. So for `callPackages-2` I re-wrote `callPackages` so that instead it creates a function with all arguments listed by `lib.setFunctionArgs`. Having done that, I would expect the following two shell calls to result in `hello cmd-arg`. However, they don't:

    > nix-shell --argstr name "cmd-arg" -A my-pkg-2-0 ./repl.nix
    hello my-pkg-f
    > nix-shell --argstr name "cmd-arg" -A my-pkg-2-1 ./repl.nix
    hello my-pkg-1

`repl.nix`:
```
let pkgs = (import <nixpkgs>) {};
in  with builtins;
rec {
  inherit (pkgs) callPackage lib makeOverridable;
  my-pkg-0 = callPackage my-pkg-f {};
  my-pkg-1 = callPackage my-pkg-f { name = "my-pkg-1" ;};
  my-pkg-2 = s@{name ? "my-pkg-2"} : callPackage my-pkg-f  s;
  my-pkg-3 = s@{...} : callPackage my-pkg-f  s;

  my-pkg-2-0 = callPackage-2 my-pkg-f {};
  my-pkg-2-1 = callPackage-2 my-pkg-f { name = "my-pkg-1" ;};

  my-pkg-f = { name ? "my-pkg-f", writeScriptBin, symlinkJoin}:
    symlinkJoin rec{
      inherit name;
      paths = [hello-pkg];
      hello-pkg = writeScriptBin "runHelloPkg.sh" say-hello;
      shellHook = say-hello;
      say-hello = ''echo hello ${name}'';
      };

  callPackage-2 = fn : over :
    let f = if lib.isFunction fn then fn else import fn;
        f' = args@{...} : makeOverridable f (auto//over//args);
        arg-def =  lib.functionArgs f
                // lib.mapAttrs (_: _: true) (auto//over);
        auto = intersectAttrs (lib.functionArgs f) pkgs;
    in lib.setFunctionArgs f' arg-def ;
}
```
**Additional context**

Entering `nix repl ./repl.nix` shows the difference that I believe is the cause of my woes. I suspect the utilities check if `my-pkg-2-0` is a function by using the `builtins` version.

    nix-repl> lib.functionArgs my-pkg-2-0
    { name = true; symlinkJoin = true; writeScriptBin = true; }

    nix-repl> builtins.functionArgs my-pkg-2-0
    error: 'functionArgs' requires a function, at (string):1:1

**Metadata**
```
> nix run nixpkgs.nix-info -c nix-info -m
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-66-generic, Ubuntu, 18.04.3 LTS (Bionic Beaver)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(tcook): `""`
 - channels(root): `"nixpkgs-20.03pre201329.f1682a7f126, nsrlpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73765
