From: "justinwoo" <justinwoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix fetchFromGitLab to use repository archive downloads
Date: Sun, 30 Dec 2018 11:17:16 +0000
Message-ID: <53073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53073
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* aligns with fetchFromGitHub's use of repository archive links

* fixes broken archive fetching due to GitLab API issues

Avoids GitLab API issues such as
<https://gitlab.com/gitlab-org/gitlab-ce/issues/38537> (see also
<https://gitlab.com/gitlab-org/gitlab-ce/issues/47336#note_103430000>,
<https://gitlab.com/gitlab-com/support-forum/issues/4015>, et al)

* fixes #48215

* Allows many emacsMelpa packages to be built (e.g. shrink-path)

###### Motivation for this change

Derivations such as shrink-path.el from emacsMelpa will not build without addressing being unable to download archives from GitLab. The method of using the GitLab API which does not correctly handle repository names simply fails, whereas use of the normal GitLab repository archives works as intended and matches the usage of the GitHub archives.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53073
base-commit: b6a6f7ac989d782e67a9a8ef7abac83355858977
