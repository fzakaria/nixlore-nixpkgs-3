From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php couchbase: remove warnings on php startup
Date: Tue, 10 Oct 2017 18:12:25 +0000
Message-ID: <30293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30293
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**WIP!**

###### Motivation for this change

On PHP Startup you got following warnings:
```
[cb,WARN] (pcbc/ext L:418) igbinary serializer is not found
[cb,WARN] (pcbc/ext L:425) zlib compressor is not found
```

I want to remove these,

###### Things done

I've added the `igbinary` package and add `igbinary` and `zlib` as `buildInputs`.
With these changes, I get the following warning:
```
PHP Warning:  PHP Startup: Unable to load dynamic library '/nix/store/ssib4rawawan5h3wc2h8r9mc56q0gy66-php-couchbase-2.3.4/lib/php/extensions/couchbase.so' - /nix/store/ssib4rawawan5h3wc2h8r9mc56q0gy66-php-couchbase-2.3.4/lib/php/extensions/couchbase.so: undefined symbol: igbinary_unserialize in Unknown on line 0
```
I really don't know how to fix this, so I thought a PR would be the best place to get good help on this. I have been googling and testing around a week now and don't have any ideas how to fix this.
Maybe anyone could help me out :)

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30293
base-commit: e458c44c2b7b2815104d4bf9894a08a41ae0cf6d
