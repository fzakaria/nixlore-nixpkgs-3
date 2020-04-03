From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [20.03] nixos/sympa: fix outgoing emails, update package version
Date: Fri, 03 Apr 2020 18:23:43 +0000
Message-ID: <84202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84202
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #83258. Should be low-risk backport because the service & package didn't exist in 19.09, nothing depends on them, and without this fix the module doesn't really work.

###### Motivation for this change

* The service has not been able to actually send emails because systemd sandboxing didn't allow it to call `sendmail` setgid wrapper. I probably broke it during the later iterations of #65397 and haven't caught it until now. Shame on me.
* New version [contains various bugfixes](https://github.com/sympa-community/sympa/blob/6.2.54/NEWS.md#6254-2020-02-24), including [CVE-2020-9369](https://nvd.nist.gov/vuln/detail/CVE-2020-9369). [not strictly needed to fix the problem]
* The `--enable-fhs` configure flag makes the resulting package layout saner, e.g. by not installing perl modules into `$out/bin`. Upstream plans to make this the default eventually. [not strictly needed to fix the problem]

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84202
base-commit: e89b1063fb586ef8d3f2f4a3fbde4d5f8ce47cc7
