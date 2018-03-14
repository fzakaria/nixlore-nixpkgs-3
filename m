From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] firefox, firefox-bin: 58.0.2 -> 59.0, firefos-esr: 52.6.0esr -> 52.7.0esr [Critical security fixes]
Date: Wed, 14 Mar 2018 23:20:28 +0000
Message-ID: <37040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37040
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Critical security fixes
- Performance improvements
- Other improvements

https://www.mozilla.org/en-US/firefox/59.0/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2018-06/
https://www.mozilla.org/en-US/firefox/52.7.0/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2018-07/
https://www.mozilla.org/en-US/firefox/52.7.1/releasenotes/

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The source archive is now distributed at different URL, so I have updated the update script. The script will not work for 58.0.2 -> 59.0 but will work for 59.0 -> next update. The script should still work for ESR versions. To test the script, replace the old URL from `mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz` to `mirror://mozilla/firefox/releases/58.0.2/source/firefox-58.0.2.source.tar.xz` first.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37040
base-commit: c940d2e1acdb17b947401f754cd3270d7ec5005c
