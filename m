From: "pop" <pop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] container-linux-config-transpiler: init at 0.4.1
Date: Wed, 19 Jul 2017 05:10:28 +0000
Message-ID: <27486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27486
X-GitHub-Login: pop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds a package.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Things to do

I am very close to finishing this, there is just one catch. The output of running `nix-build -A ct.all` produces:

```
$ ls result-bin/bin/
internal  tools
```

The `internal` binary should be called `ct` and the `tools` binary should be discarded. I do not know ho to do this and despite my best efforts I have not been able to figure out the best way to fix this issue. 

Once I am able to rename the binary the package should be ready to be merged, barring any welcomed feedback from the nixpkgs maintainers.

This is my first time contributing to nixpkgs. I am very excited to help the project. Feedback is welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27486
base-commit: c9f487ac5d8a946cc51e7ece42d6590ef65994bc
