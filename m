From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] palemoon: 27.9.4 -> 28.6.0.1, refactor
Date: Tue, 09 Jul 2019 11:36:58 +0000
Message-ID: <64499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64499
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

supersedes #51161
closes #51160

![Screenshot_NixOS_19 03_2019-07-09_08:36:04](https://user-images.githubusercontent.com/23431373/60887381-8b53fa80-a254-11e9-99c5-96892329948a.png)

---

GConf dependency added as discussed in #55161.

The NixOS build problem that was encountered there took some log digging to find:
There was an attempted invocation of `m4` that failed, but didn't causes an abortion of the build phase. Later on, that seemingly resulted in some files missing and an abortion of the install phase.

This seems to have not been an issue on non-NixOS systems, where the lack of sandboxing lead to `m4` being found inside the user's PATH?

The configure script also checks for the presence of `wget`, but I don't know what for. Just to be safe, I added it to `buildInputs` as well.

I think `gstreamer` was deprecated afew versions ago and can be removed from `buildInputs`, I will do some testing in general to figure out what else might not be required anymore though.

(Also, it looks like Pale Moon can be built for GTK3 so having a `withGtk3` option could make sense, question would be how endorsed that is by upstream and if it may continue using the official branding in that case.)

---

~~A major *not-nice* aspect of this PR is a set of exceptions that get thrown during the install phase:~~
~~They don't abort the installation however, and the browser appears to work fine. I don't know how to fix those yet, but I'll look into it. If anyone wants to help me, be my guest ofc. :slightly_smiling_face:~~

See comment below.

###### Motivation for this change

see #51160

tl;dr, the currently packaged version is

1) out-of-date
2) frequently complaining about being out-of-date
3) lacking important security updates that have been added since its release

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64499
base-commit: 4464d4e57cdb9065fbe24444b5826b0581c7863f
