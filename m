From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elk: 6.3.2 -> 6.5.1
Date: Thu, 29 Nov 2018 11:54:18 +0000
Message-ID: <51225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51225
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* https://www.elastic.co/guide/en/elasticsearch/reference/6.5/release-notes-6.5.1.html
* https://www.elastic.co/guide/en/logstash/6.5/logstash-6-5-1.html
* https://www.elastic.co/guide/en/kibana/6.5/release-notes-6.5.1.html
* https://www.elastic.co/guide/en/beats/libbeat/6.5/release-notes-6.5.1.html

Also includes the new `journalbeat6` beat which is a replacement for `journalbeat` which is now maintained by Elastic.

###### Things done

The following tests succeed on my system:

* `$ nix-build nixos/tests/elk.nix -A ELK-6 `
* `$ NIXPKGS_ALLOW_UNFREE=1 nix-build nixos/tests/elk.nix -A ELK-6 --arg enableUnfree true`

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51225
base-commit: c4852e3d3158b535656e55da0cb60da880b76550
