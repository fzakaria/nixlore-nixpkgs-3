From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tup: Let tup passthrough NIX_* env vars
Date: Mon, 22 Apr 2019 10:23:02 +0000
Message-ID: <60016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60016
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`tup` prunes all environment variables for all subprocesses that it starts. Some variables like `PATH` are passed through. This prevents `nix-shell` C and C++ environments from giving the compiler the right include and library folders for compiling/linking with/against external libraries.

At least the variables are needed for the typical c/c++ wrapper in nix:

- `NIX_CFLAGS_COMPILE`
- `NIX_LDFLAGS`
- `NIX_CC_WRAPPER_x86_64_unknown_linux_gnu_TARGET_HOST` (If this is not set in the env, then the compiler wrapper will also not consume the other two vars, which is critical)

This PR adds a patch to `tup` which passes through all environment variables that are prefixed with `NIX_` in order to provide a painless build experience in e.g. C++ projects with external libs.

This only affects the tup workflow in `nix-shell`. (For sandboxed nix build environments, users typically use `tup generate` to generate a shell script that performs the build process, because `tup` wants the SUID bit set, which is not allowed within `nix-build`)

Example:

Tup project with `hello.cpp`:
```c++
#include <boost/lexical_cast.hpp>
#include <iostream>

int main() {
  std::cout << "Hello World!\n"
    << "Boost: " << (BOOST_VERSION / 100000) << '.'
                 << (BOOST_VERSION / 100 % 1000) << '.'
                 << (BOOST_VERSION % 100) << '\n';
}
```
...and `Tupfile`:
```
: hello.cpp |> c++ hello.cpp -o hello |> hello
```
When building this with an unpatched `tup` in a `nix-shell`, you get the following error:
```bash
$ nix-shell -p boost tup --run "tup"
[ tup ] [0.000s] Scanning filesystem...
[ tup ] [0.000s] Reading in new environment variables...
[ tup ] [0.000s] No Tupfiles to parse.
[ tup ] [0.000s] No files to delete.
[ tup ] [0.000s] Executing Commands...
* 0) c++ hello.cpp -o hello                                                                                         
hello.cpp:1:10: fatal error: boost/lexical_cast.hpp: No such file or directory
 #include <boost/lexical_cast.hpp>
          ^~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
 *** tup messages ***
 *** Command ID=28 failed with return value 1
 [ ] 100%
 *** tup: 1 job failed.
```
The patched version correctly passes through all the nix vars to the compiler wrapper and then it works:
```bash
$ NIX_PATH=nixpkgs=patchednixpkgs nix-shell -p boost tup --run "tup"
[ tup ] [0.000s] Scanning filesystem...
[ tup ] [0.011s] Reading in new environment variables...
[ tup ] [0.011s] Parsing Tupfiles...
 0) [0.003s] .
 [ ] 100%
[ tup ] [0.020s] No files to delete.                                                                                              
[ tup ] [0.020s] Generating .gitignore files...
[ tup ] [0.026s] Executing Commands...
 0) [0.592s] c++ hello.cpp -o hello                                                                                               
 [ ] 100%
[ tup ] [0.628s] Updated.     
```
...because this time the compiler got all the include folders right via `NIX_CFLAGS_COMPILE`.

(please note that in order to perform this at home one needs to delete the `.tup` directory in the project and rerun `tup init` because that folder's state would lead to the same old error)

An alternative to this patch is prepending the following lines to every tup project's root `Tupfile`:
```
export NIX_CFLAGS_COMPILE
export NIX_LDFLAGS
export NIX_CC_WRAPPER_x86_64_unknown_linux_gnu_TARGET_HOST
```
This does also work, but please note that:

- This is the same for _all_ tup projects just to be able to use `nix-shell`, so i'd personally prefer `tup` not taking these nix-specific env vars away in the first place
- the `NIX_CC_WRAPPER...` env var name is arch- and OS-specific, so this is not a portable addition to tupfiles... The `tup` patch presented does it right, no matter what target platform is selected, because it is generic.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60016
base-commit: 1f9943bcb0e6f52359f02eefde7af64a9307b8a9
