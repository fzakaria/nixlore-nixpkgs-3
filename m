From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [17.09] Apache Spark address CVE-2017-12612
Date: Thu, 11 Jan 2018 12:23:18 +0000
Message-ID: <33740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33740
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

During a routine check I found that our current Apache Spark version is affected by CVE-2017-12612.

This PR marks the ancient Apache Spark version form the 1.6 branch as insecure. It doesn't receive any updates anymore.

The minor version bump for the 2.1 branch should fix the mentioned CVE among some upstream fixes [1].

CC maintainers and contributors:  @thoughtpolice @offlinehacker @cko @mboes @samuelrivas

[1] https://issues.apache.org/jira/secure/ReleaseNote.jspa?projectId=12315420&version=12340295

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33740
base-commit: 3007961d3de89280c4384c54d00a52fa70242fde
