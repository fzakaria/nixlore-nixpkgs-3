From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] marvin: init at 19.1.0
Date: Sat, 12 Jan 2019 12:06:24 +0000
Message-ID: <53839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53839
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The Marvin Suite is one of the finest skeletal structure drawing programs that is available free of cost to the end user. There are some features one must pay for, but most of them are advanced features that many users, like myself, don't really care about. Here's a screenshot showing it running, opened to a molecule of clozapine:

![screenshot_20190112_220048](https://user-images.githubusercontent.com/4717341/51072949-93701a80-16b5-11e9-8841-1ea678fbe4da.png)

. I have added myself to the maintainers list, as this package, of course, needs a maintainer. 

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Area that could do with some improvement
[Line 9 of the default.nix](https://github.com/fusion809/nixpkgs/blob/3f51913ca67eba6216d8458126cb2aafd0d0105c/pkgs/applications/science/chemistry/marvin/default.nix#L9) file could do with some improvement. Namely, if anyone knows a way I could let the nix file determine the version 19.1 from the full version 19.1.0, and use it in the URL, it'd be much appreciated :). I've tried using `${version%.?}` and sadly, it merely caused Nix to give the error message:

```bash
error: syntax error, unexpected $undefined, expecting '}', at /home/fusion809/GitHub/mine/packaging/nixpkgs/pkgs/applications/science/chemistry/marvin/default.nix:9:77
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53839
base-commit: 429166fea23e372ca1e5df2b1d062394ba4505cb
