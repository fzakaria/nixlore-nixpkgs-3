From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/24] resholve: init at 0.4.0
Date: Thu, 23 Apr 2020 00:09:01 +0000
Message-ID: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Give the Nix ecosystem a new superpower: resolving external dependencies in shell scripts.

Shell scripts/libraries with external dependencies are an odd duck in the Nix ecosystem. Packaging them with Nix doesn't ensure dependencies are available at runtime or address the possibility that the script could run executables provided by packages other than those specified as dependencies, for example.

###### More information

This PR packages a project of mine, https://github.com/abathur/resholve, and provides a Nix build function. resholve is built atop the parser from the Oil shell project. A fair portion of the Nix code in this PR is just packaging/building a development version of Oil.

The PR itself isn't terribly useful for seeing what it _does_; it'll help to look at some additional resources:
- #107182 shows how I've used it to package a new shell library.
- [This commit](https://github.com/abathur/resholve/commit/7288d42e1fa78e2b228884b495d998e6a35d7708) shows (roughly, I'm synthesizing this) how you'd resholve the existing shunit2, and how it would change the script that ends up in the store.
- The repo includes two demos (shell API, Nix API), which you can read about (including invocation instructions) at https://github.com/abathur/resholve/blob/master/demos.md.

FWIW, I dogfood resholve in my own darwin-configuration, where it is responsible for building a chain of packages structured like:
- my bashrc
   - a bash history-management module I'm developing
      - an event-based shell-profile "orchestration" framework I'm developing to support both of the above
         - a third-party bash event/promise library (now PRed in #107182)

A question came up during review about whether some of the packages in `deps.nix` should be split out into standalone packages. I've resolved the thread, but others may have the same question so I'm keeping the answer somewhere easier to find:
> > BTW, having oilshell and maybe oildev available in `all-packages` is probably a good idea, since those packages are kinda interesting. You could, for example, open a PR with only `oildshell`, `oildev` and maybe `py-yajl`, making it easier to review only those dependencies. Afterwards you could make this PR depends on those dependencies.
>
> I have reservations about this.
>
> I'm happy to break these out if there's a clear imperative, but they are all pretty idiomatic (and all ultimately subservient to the oildev package itself). I don't anticipate them adding standalone value to nixpkgs in the short run.
>
> 1. The Oil shell already has a binary user package included here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/oil/default.nix
> 2. oildev isn't (for now) a _real thing_ that the Oil project intentionally publishes--it's a fiction created by forcibly patching-and-packaging Oil's python code in order to build resholve
>
>    * Because these Python APIs aren't intentionally published for external consumption and Oil is still a fast-changing young project, they aren't stable. I'd be very surprised if more than one consumer could share a single version of it for long.
>    * AFAIK resholve is the only consumer of this. No one's asked me about using it.
>    * resholve still needs [~140 lines of code](https://github.com/abathur/resholve/blob/d990fc06b504d761ff811bd1ad8075bdceb61dd0/resholve#L23-L161) just to monkeypatch all of oil's packages into a unified oil.* namespace. If anyone used it without this shim, all of its subpackages would leak into the root Python package namespace.
>    * I can't guarantee any Oil code paths that resholve doesn't exercise actually work.
>    * Because resholve is very tightly coupled to Oil's internal Python APIs, there's a fair chance any update of this would break resholve.
> 3. [py-yajl](https://github.com/oilshell/py-yajl) is Oil's fork of https://github.com/rtyler/py-yajl. They've modified it, dropped tests they don't need, and cut code they don't use. I have no idea how suitable it is or isn't for general use. Oil has made no attempt to promote their py-yajl fork, it has no stars, and I have zero reason to expect that Oil would support it in any way.

cc @grahamc @worldofpeace

###### Known issues

~The current design of the Nix API assumes all of the shell files can be resolved with the same settings, and it won't be terribly obvious what to do (aside from break it up into multiple derivations, or override to manually invoke resholve) in these cases.~

~I'm not sure what the best approach here is. For reference, here's one possible approach from @grahamc: https://gsc.io/content-addressed/92d2781347e6e0d9b761ff2d4512d6885f48d8fb6a97db15f0ba5f4863ec91bd.nix~

I have pushed a ~tentative~ fix for this; see https://github.com/NixOS/nixpkgs/pull/85827#issuecomment-747831206 and d36bb7d

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions (in CI)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85827
base-commit: 83f741080e09c92f2a95da4ca54a1d24b19f9a41
