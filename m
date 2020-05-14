From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_activemq:_5.14.5_=E2=86=92_5.15.12?=
Date: Thu, 14 May 2020 15:55:05 +0000
Message-ID: <87827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87827
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

>CVE-2020-1941 - XSS in WebConsole
>
>Severity: Medium
>
>Vendor:
>The Apache Software Foundation
>
>Versions Affected:
>Apache ActiveMQ 5.0.0 - 5.15.11
>
>Description:
>The webconsole admin GUI is open to XSS, in the view that lists the contents of a queue.
>
>Mitigation:
>Upgrade to Apache ActiveMQ 5.15.12.
>
>Credit:
> This issue was discovered by:
>
> * PrzemysĹ‚aw Kowalski <przemyslawk () stmsolutions pl>

https://seclists.org/oss-sec/2020/q2/108

Fixes: CVE-2020-1941

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87827
base-commit: 3d60859dfb4ce21fa50d3f4edde99bea0bbf40a8
