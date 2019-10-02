From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ruby: 2.4.7 -> 2.4.9, 2.5.6 -> 2.5.7, 2.6.4 -> 2.6.5
Date: Wed, 02 Oct 2019 08:37:26 +0000
Message-ID: <70232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70232
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
CVE-2019-16255: A code injection vulnerability of Shell#[] and Shell#test
CVE-2019-16254: HTTP response splitting in WEBrick (Additional fix)
CVE-2019-15845: A NUL injection vulnerability of File.fnmatch and File.fnmatch?
CVE-2019-16201: Regular Expression Denial of Service vulnerability of WEBrick’s Digest access authentication

+ 2.6.5 https://www.ruby-lang.org/en/news/2019/10/01/ruby-2-6-5-released/
+ 2.5.7 https://www.ruby-lang.org/en/news/2019/10/01/ruby-2-5-7-released/
+ 2.4.9
  - https://www.ruby-lang.org/en/news/2019/10/01/ruby-2-4-8-released/
  - https://www.ruby-lang.org/en/news/2019/10/02/ruby-2-4-9-released/

~note: I haven't included 2.4.8, because the released tarball doesn’t install under non-root user https://bugs.ruby-lang.org/issues/16197~
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70232
base-commit: 0fe1972e8c7b12de541d7e602e2bb5d6cba72d2d
