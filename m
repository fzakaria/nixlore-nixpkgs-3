From: "micxjo" <micxjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pcre: patch CVE-2016-1283
Date: Fri, 08 Apr 2016 21:22:07 +0000
Message-ID: <14546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14546
X-GitHub-Login: micxjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

> The pcre_compile2 function in pcre_compile.c in PCRE 8.38 mishandles the `/((?:F?+(?:^(?(R)a+\"){99}-))(?J)(?'R'(?'R'<((?'RR'(?'R'\){97)?J)?J)(?'R'(?'R'\){99|(:(?|(?'R')(\k'R')|((?'R')))H'R'R)(H'R))))))/` pattern and related patterns with named subgroups, which allows remote attackers to cause a denial of service (heap-based buffer overflow) or possibly have unspecified other impact via a crafted regular expression, as demonstrated by a JavaScript RegExp object encountered by Konqueror.
- We are vulnerable to this, you can try compiling the above pattern with any number of things in nixpkgs that use pcre, e.g. in zsh `zmodload zsh/pcre; pcre_compile "/((?:F?+(?:^(?(R)a+\"){99}-))(?J)(?'R'(?'R'<((?'RR'(?'R'\){97)?J)?J)(?'R'(?'R'\){99|(:(?|(?'R')(\k'R')|((?'R')))H'R'R)(H'R))))))/"` core dumps.
- As demonstrated this seems to "only" be a DOS vector, but the [Arch Security Advisory](https://lists.archlinux.org/pipermail/arch-security/2016-March/000583.html) suggests the possibility of crafting a pattern to trigger arbitrary code execution.

> Exploits with advanced Heap Fengshui techniques may allow
> an attacker to execute arbitrary code in the context of the user running
> the affected application.
- This triggers a large rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14546
base-commit: bd4720a7d6248ca01996fe801e5edfe5ce1804b7
