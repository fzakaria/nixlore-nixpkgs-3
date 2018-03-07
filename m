From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add opentimestamps
Date: Wed, 07 Mar 2018 11:14:46 +0000
Message-ID: <36414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36414
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for this change
Add [opentimestamps](https://opentimestamps.org/)-client with all Python dependencies

## Additional info to help reviewing

### pysha3
Dependency of `opentimestamps`
https://github.com/tiran/pysha3
https://pypi.python.org/pypi/pysha3

### opentimestamps
Main library, used by the client
https://github.com/opentimestamps/python-opentimestamps
https://pypi.python.org/pypi/opentimestamps/0.2.1

### opentimestamps-client
https://pypi.python.org/pypi/opentimestamps-client/0.5.1
https://github.com/opentimestamps/opentimestamps-client

We can't use the pypi source because it doesn't include `README.md` which is
[needed in setup.py](https://github.com/opentimestamps/opentimestamps-client/blob/9ac6cc53780b76c8c72e3c6553dc16b651fa55de/setup.py#L12). Fetch the pypi source:
```
nix-build --no-out-link  -E '(import <nixpkgs> {}).pythonPackages.fetchPypi {
   pname = "opentimestamps-client";
   version = "0.5.1";
   sha256 = "1pcch5fnazaw5dxbh4r0nx5f16xrbky81hgq10gs4hgip9zf9z2a";
}'
```
## Further additions
If you'd welcome it, I could also add [opentimestamps-server](https://github.com/opentimestamps/opentimestamps-server)

## Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36414
base-commit: 41939f29a128e48b0414a118342c63ae0e887591
