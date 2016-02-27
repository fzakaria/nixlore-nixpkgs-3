From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove all dots at end of descriptions
Date: Sat, 27 Feb 2016 00:53:06 +0000
Message-ID: <13496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13496
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested via `nix.useChroot`.
- [ ] Built on platform(s): .
- [ ] Tested compilation of all pkgs that depend on this change.
- [ ] Tested execution of binary products.
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Is this something that we want to do ? It might make it harder for some of the long-running branches to rebase. Although they usually touch the code and not the descriptions.

Specially crafted for @JagaJaga

```
find -name "*.nix" -exec sed -e 's|\(description.*\)\.";|\1";|g' -i {} \;
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13496
base-commit: 158ff99ae41ff8f00a3b1efcdac56926304c6a14
