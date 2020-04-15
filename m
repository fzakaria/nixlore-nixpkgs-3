From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Support Canon iP72*0 and other printers - Work in progress, help needed
Date: Wed, 15 Apr 2020 19:41:04 +0000
Message-ID: <85325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85325
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Canon iP72*0 does not work in nixos currently.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

# Questions

I'm not a C dev and I have no experience with `autoconf`. I simply copied `pkgs/misc/cups/drivers/cnijfilter_4_00/default.nix`, downloaded the source from the Canon website (http://gdlp01.c-wss.com/gds/3/0100004693/01/cnijfilter-source-3.80-1.tar.gz) and tried to fiddle around to get as far as I could.

* Did I do most things right so far?
* How can I improve my code?
* Right now, it doesn't build. the build error is:
```
gcc  -O2 -L../../../com/libs_bin64 -L../../../lgmon/src  -o cnijnpr cnijnpr.o -lcnnet -lbscc2sts -ldl 
/nix/store/sq2b0dqlq243mqn4ql5h36xmpplyy20k-binutils-2.31.1/bin/ld: cannot find -lbscc2sts
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:337: cnijnpr] Error 1
make[2]: Leaving directory '/build/source/cngpijmon/cnijnpr/cnijnpr'
make[1]: *** [Makefile:353: all-recursive] Error 1
make[1]: Leaving directory '/build/source/cngpijmon/cnijnpr'
make: *** [Makefile:294: all] Error 2
```
What can I do here? It seems the file `bscc2sts.c` is in the `lgmon/src` directory, but still the linker doesn't find it.
* @chpatrick @jerith666 you added similar wrappers before, can you give some guidance?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85325
base-commit: 55e327244ae04157268b986732fba23d6e3b0d05
