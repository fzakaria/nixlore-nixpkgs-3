From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_{4_8,grsec_nixos}: patch to fix build failure
Date: Tue, 13 Dec 2016 12:29:40 +0000
Message-ID: <21118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21118
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Frequent kernel build failures have plagued the release branch since upgrading from 4.8.12. My understanding is this issue as fixed a long time ago, but it appears to have opened up since. This patch should hopefully fix the issue.

Example problem: https://hydra.nixos.org/build/44743895/nixlog/1

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---


crypto/rsa_helper.c:18:28: fatal error: rsapubkey-asn1.h: No such file or directory

cc @joachifm (grsec)
cc @fpletz (kernel)
cc @NeQuissimus (kernel)

I'd like to get this done before tomorrow so we can have prompt releases.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21118
base-commit: cbdc94f2b7798ac4b2c0f1b564607e64a03996d2
