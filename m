From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Sat, 11 Apr 2020 20:10:03 +0000
Message-ID: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This does a few different, but related things to the PHP packaging:
***
It implements the override pattern for builds done with `withExtensions` / `buildEnv`, so that we can, for example, write
```nix
php.override { fpmSupport = false; }
```
and get a PHP package with the default extensions enabled, but PHP compiled without fpm support.
***
It reworks `withExtensions` / `buildEnv` to handle currently enabled extensions better and make them compatible with `override`. They now accept a function with the named arguments `enabled` and `all`, where `enabled` is a list of currently enabled extensions and `all` is the set of all extensions. This gives us several nice properties:

- You always get the right version of the list of currently enabled extensions

- Invocations chain

- It works well with overridden PHP packages - you always get the correct versions of extensions

As a contrived example of what's possible, you can add ImageMagick, then override the version and disable fpm, then disable cgi, and lastly remove the `zip` extension like this:
```nix
{ pkgs ? (import <nixpkgs>) {} }:
with pkgs;

let
  phpWithImagick = php74.withExtensions ({ all, enabled }: enabled ++ [ all.imagick ]);

  phpWithImagickWithoutFpm743 = phpWithImagick.override {
    version = "7.4.3";
    sha256 = "wVF7pJV4+y3MZMc6Ptx21PxQfEp6xjmYFYTMfTtMbRQ=";
    fpmSupport = false;
  };

  phpWithImagickWithoutFpmZip743 = phpWithImagickWithoutFpm743.withExtensions (
    { enabled, all }:
      lib.filter (e: e != all.zip) enabled);

  phpWithImagickWithoutFpmZipCgi743 = phpWithImagickWithoutFpmZip743.override {
    cgiSupport = false;
  };
in
  phpWithImagickWithoutFpmZipCgi743
```
***
It automatically includes all needed internal dependencies when specifying extensions. Whereas earlier you had to manually include all extensions your wanted extension depended on:
```nix
php74.withExtensions ({all, ...}: with all; [ mysqlnd pdo pdo_mysql ])
```
now specifying the one you want should suffice:
```nix
php74.withExtensions ({all, ...}: with all; [ pdo_mysql ])
```
***
It deprecates the last `config.php.*` options, since the affected parameters can now be set directly in the override.
***
It makes the wrapped php build and the `php.ini` available as attributes of a package built with `php.buildEnv` / `php.withExtensions`.
***
Note that a large portion of the diff is whitespace changes, so you'll probably want to view it with `Hide whitespace changes` checked.

cc @aanderse @etu

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85026
base-commit: 519b7d24f43a0ffbbd14f598e2b338dd1283cc2f
