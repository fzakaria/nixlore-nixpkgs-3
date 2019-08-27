From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkgmap: init at 4289
Date: Tue, 27 Aug 2019 11:39:04 +0000
Message-ID: <67560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67560
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

> The mkgmap program takes OpenStreetMap data and generates a map in the Garmin .img file format so that it can be loaded onto compatible GPS units.
http://www.mkgmap.org.uk/

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

```bash
$ nix path-info -Sh ./result
/nix/store/2ww7c5qlh1kcl4rl2phh2ifsdmjcsdl6-mkgmap-r4289	 386.7M
$ tree result/
result/
├── bin
│   └── mkgmap
└── share
    ├── java
    │   └── mkgmap
    │       ├── lib
    │       │   ├── 0fi30jxc65ny98vqns4rgdghg9z0l904-osmpbf.jar
    │       │   ├── aq2zp403ym0v91i7hdf6mk7nd9d7g61z-protobuf-java-2.5.0.jar
    │       │   └── qanpvgsz9d5ykvfjsanrhhmcpyc1zxhr-fastutil.jar
    │       └── mkgmap.jar
    └── man
        └── man1
            └── mkgmap.1.gz

7 directories, 6 files
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67560
base-commit: 3c3f198b94c55f616688d52306e33301ba69ded5
