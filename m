From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] linux: Backports linux kernel 4.17 to 18.03
Date: Sun, 08 Jul 2018 22:07:44 +0000
Message-ID: <43235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43235
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`linuxPackages_latest` [was (understandably) downgraded from 4.16 to 4.14, since the 4.16 series isn't supported anymore](https://github.com/NixOS/nixpkgs/commit/298e170b36b79f4c6b19816a7abbf8392a490840).

The commit message was:

> It would be nice to have 4.17, but ATM it won't build;
> some changes in the (shared) kernel config would be needed.

Here I have backported with cherry-picked conflict-resolved the relevant commits to make 4.17 build for 18.03, and the relevant updates. Do tell if keeping the whole commit history cherry-picked is too much.

###### Testing done

I am currently dogfooding the use of 4.17 on 18.03 with this branch on my machine.

I don't know of NixOS tests that test `linuxPackages_latest`. I don't know either if one of tests can be used to test another kernel.

I have not tested most packages depending on the kernel, except the default settings [+ VirtualBox](https://github.com/NixOS/nixpkgs/pull/43237).

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - 🆖 macOS
   - ❌ other Linux distributions
- ❓ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ❌ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- 🆖 Tested execution of all binary files (usually in `./result/bin/`)
- ✔️ Determined the impact on package closure size (by running `nix path-info -S` before and after) **new package, closure sizes goes from 0 to 66304848**.
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43235
base-commit: e930c685d516bf73cd77fee46862347dca54f00a
