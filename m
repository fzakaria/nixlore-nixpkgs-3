From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nbd: add which to buildInputs
Date: Fri, 14 Sep 2018 01:15:56 +0000
Message-ID: <46635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46635
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The `nbd` build complains numerously about not being able to find the `which` package during its testing phase:
```
make  check-TESTS
make[3]: Entering directory '/build/nbd-3.18/tests/run'
./simple_test: line 9: which: not found
./cfg1
5442: Requests: 0
** Message: 01:01:44.884: 5442: Throughput read test (without flushes) complete. Took 0.080 seconds to complete, 50.222Mib/s
PASS: cfg1
./simple_test: line 9: which: not found
./cfgmulti
5463: Requests: 0
** Message: 01:01:45.988: 5463: Throughput read test (without flushes) complete. Took 0.079 seconds to complete, 50.925Mib/s
5469: Requests: 0
** Message: 01:01:46.068: 5469: Throughput read test (without flushes) complete. Took 0.077 seconds to complete, 52.084Mib/s
PASS: cfgmulti
./simple_test: line 9: which: not found
./cfgnew
5490: Requests: 0
** Message: 01:01:47.178: 5490: Throughput read test (without flushes) complete. Took 0.084 seconds to complete, 47.414Mib/s
PASS: cfgnew
./simple_test: line 9: which: not found
./cfgsize
```
and so on.

I'm not sure why the build doesn't fail under these conditions, but anyway, simply adding `which` to its `buildInputs` fixes this.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46635
base-commit: 61b2e0cba8d1faacd5ea80c6a332c1840412be19
