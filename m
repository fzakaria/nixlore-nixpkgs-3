From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [Do Not Merge [yet]] Update jupyterlab
Date: Sun, 25 Aug 2019 03:19:45 +0000
Message-ID: <67423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Do not merge yet, this is dependent on https://github.com/NixOS/nixpkgs/pull/67422

Closes https://github.com/NixOS/nixpkgs/issues/65625

This introduces `jsonschema3` in parallel to `jsonschema` (version 2), because apparently [a lot of python packages probably still depend on v2](https://github.com/NixOS/nixpkgs/pull/65824#issuecomment-517885153)

Ping @FRidh @JonathanReeve 

###### Things done

- [ ] Tested that the new version actually works. I'd like @JonathanReeve to do that because I'm not a jupyterlab user
- [x] Built using sandboxing
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67423
base-commit: 044cc701c23ede96355eb1dc997985b4dfac0372
