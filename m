From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] [WIP/RFC] make-derivation: default name if pname and version are both set
Date: Thu, 07 Jun 2018 11:24:08 +0000
Message-ID: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is done in, for example, `buildPythonPackage`

###### TODO

- [x] The basic change (c313e07) 
- [x] Remove `name = "${pname}-${version}"` from packages that define it that way (ef6ece0) 
- [ ] Update a lot of Gnome packages such that they don't use `${name}` in the `fetchUrl` anymore (see
af1b4f4)
- [ ] Change `name = "foobar-${version}"` for to `pname = "foobar"` for packages that define it that way (WIP on my machine, will give a lot of pings once I push it: there are 3k+ packages that use this method.)
- [ ] Documentation:
    - [ ] Document that this exists
    - [ ] Recommend it as the default way of defining packages?
- [ ] Cleanup:
    - [ ] Remove `rec` from packages that don't need it anymore
    - [ ] Squash/reorder a few commits in this pr
- [ ] A full build to check that I didn't make any mistakes.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41627
base-commit: 398112988e61f30cc9cdb5effb0ecb3317436c36
