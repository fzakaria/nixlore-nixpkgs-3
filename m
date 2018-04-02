From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add user channels to the default nix path
Date: Mon, 02 Apr 2018 19:23:53 +0000
Message-ID: <38351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38351
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See https://github.com/NixOS/nix/issues/2033

I'll backport upon merge.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [X] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```
$ nix-channel --add https://nixos.org/channels/nixpkgs-unstable nixpkgsunstable

$ nix-channel --update
unpacking channels...
created 5 symlinks in user environment

$ nix-build '<nixpkgsunstable>' -A gitFull            
/nix/store/9i8vdd4757xnvyflf0fhszjw74cy74ib-git-2.16.2

$ nix run -f '<nixpkgsunstable>' gitFull  

[grahamc@Morbo:~]$ which git
/nix/store/9i8vdd4757xnvyflf0fhszjw74cy74ib-git-2.16.2/bin/git

[grahamc@Morbo:~]$ exit

$ nix-instantiate -E '(import <nixpkgsunstable> {}).gitFull'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/2iz7n7x4rldrn4dg9s5bg6a3qlxna7ms-git-2.16.2.drv
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38351
base-commit: b8f9b2e55266d7f41b1056fb2238e4bc0b69f36e
