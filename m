From: "NRHelmi" <NRHelmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] aws-xray-daemon-V3.0.0 | awx-xray-daemon: init at V3.0.0
Date: Mon, 07 Jan 2019 14:27:07 +0000
Message-ID: <53565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53565
X-GitHub-Login: NRHelmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The AWS X-Ray daemon is a software application that listens for traffic on UDP port 2000, gathers raw segment data, and relays it to the AWS X-Ray API.

The pull request contains the xray daemon packaged next to its nixos service.
This should add support to aws xray daemon in nixos.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions (ubuntu 16.04)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
nix path-info -rS /nix/store/gbppfb3i7xv6lp7n5ng015x09kqmldnj-aws-xray-daemon-V3.0.0-bin
/nix/store/794g4fijpi67xk9ri99f8i0hhmj49rr9-tzdata-2018g              	    2095096
/nix/store/gbppfb3i7xv6lp7n5ng015x09kqmldnj-aws-xray-daemon-V3.0.0-bin	   37261432
/nix/store/xdsjx0gba4id3yyqxv66bxnm2sqixkjj-glibc-2.27                	   25010568
/nix/store/yzfwmssgpkff21f4xcnk2m8vav6nwlah-iana-etc-20180905         	     562856
```
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
 
##### I think I'm missing the maintainer. Don't know who to set to ?
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53565
base-commit: e1d98548167f52425c089b81f594dfa9c58a5e02
