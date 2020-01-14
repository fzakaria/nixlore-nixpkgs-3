From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/test: added verbose output for failed tests
Date: Tue, 14 Jan 2020 08:57:13 +0000
Message-ID: <77662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77662
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
While porting some tests to use the new python test-driver, some of the subtests failed. Finding the exception and the respective subtest was annoyjing for me, since there is a lot of other output printed to the terminal. At a NixOS meetup @0x4A6F approached me and asked me if I could make some changes in the test-driver, such that the failed tests are shown in a clear way.

This was the output before the changes:
```
1 out of 2 tests succeeded
cleaning up
killing machine (pid 6)
```
This is the new output:
```
1 out of 2 tests succeeded
The following tests have failed:
 - Test "root fs is fsckd" failed with error: "Failing for demonstration purposes"
cleaning up
killing machine (pid 6)
```
I'm sure that there are a few more improvements that can be done to make the output uncluttered. Feel free to comment your ideas.

@tfc @flokli @worldofpeace #72828
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77662
base-commit: 69aa28a19594bc26fa512bb872695534e78b6d61
