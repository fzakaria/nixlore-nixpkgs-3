From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cargo-geiger: init at 0.7.3
Date: Sat, 02 Nov 2019 22:42:17 +0000
Message-ID: <72633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72633
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[cargo-geiger](https://github.com/anderejd/cargo-geiger): Detects usage of unsafe Rust in a Rust crate and its dependencies.

I recently discovered [safety-dance](https://github.com/rust-secure-code/safety-dance) and figured cargo-geiger would be a nice utility to have on nixpkgs.
___
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
___
Seems to work fine without any tweaks.

Some sample output from the [url](https://github.com/servo/rust-url) crate:
```
    Checking matches v0.1.8
    Checking smallvec v0.6.12
    Checking percent-encoding v2.1.0 (/home/evanjs/src/crates/rust-url/percent_encoding)
    Checking unicode-bidi v0.3.4
    Checking unicode-normalization v0.1.8
    Checking idna v0.2.0 (/home/evanjs/src/crates/rust-url/idna)
    Checking url v2.1.0 (/home/evanjs/src/crates/rust-url)
     Finished dev [unoptimized + debuginfo] target(s) in 4.10s
    Scanning done

Metric output format: x/y
    x = unsafe code used by the build
    y = total unsafe code found in the crate

Symbols: 
    :) = No `unsafe` usage found, declares #![forbid(unsafe_code)]
    ?  = No `unsafe` usage found, missing #![forbid(unsafe_code)]
    !  = `unsafe` usage found

Functions  Expressions  Impls  Traits  Methods  Dependency

0/0        6/6          0/0    0/0     0/0      !  url 2.1.0
0/0        1/1          0/0    0/0     0/0      !  ├── idna 0.2.0
0/0        0/0          0/0    0/0     0/0      ?  │   ├── matches 0.1.8
0/0        0/0          0/0    0/0     0/0      :) │   ├── unicode-bidi 0.3.4
0/0        0/0          0/0    0/0     0/0      ?  │   │   └── matches 0.1.8
0/0        20/20        0/0    0/0     0/0      !  │   └── unicode-normalization 0.1.8
2/2        322/322      4/4    1/1     13/13    !  │       └── smallvec 0.6.12
0/0        0/0          0/0    0/0     0/0      ?  ├── matches 0.1.8
0/0        3/3          0/0    0/0     0/0      !  └── percent-encoding 2.1.0
```
___
I had to use `rev = "${pname}-${version}";` for `rev` as there are two programs in the repository (including the releases section): cargo-geiger and geiger.

I'm following the updates for `cargo-geiger`, so I have to use this rather than e.g. `v${version}`.
Happy to do whatever is cleanest, though.
___
Also, I have not tested on a Mac, but would be happy if somebody was able to do so.

Aside from installation, all that needs to be done for testing is running `cargo geiger` from a "normal" (/singular) Rust project -- e.g. not a virtual workspace, such as the root of the main Rust repo.
___
Finally, I noticed there are categories for `development/tools/rust` and  `tools/package-management`.
There seemed to be some overlap between the two categories, so I just settled with `development/tools/rust` for now.
Happy to modify this if there is a better option.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72633
base-commit: b938107a8f5cf4749f3be7e5b2d3fb639b115ef4
