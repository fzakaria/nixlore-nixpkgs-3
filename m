From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] as31: Apply Debian patch for CVE-2012-0808
Date: Sat, 24 Sep 2016 00:15:16 +0000
Message-ID: <18904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18904
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix CVE-2012-0808. Patch is from Debian (https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=655496).
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Shoutout to #18856, due to which I just discovered monitor.nixos.org despite using Nix for quite a while now, which let me know of this vulnerability in the packages I maintain.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18904
base-commit: 53c660dbc863d5e9a4a8ad40b2cd4985fc83fc99
