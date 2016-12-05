From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_In_`lib/trivial/makeExtensible*`_allow_extenders_to?= =?utf-8?q?_refer_to_refixer_=E2=80=A6?=
Date: Mon, 05 Dec 2016 17:04:57 +0000
Message-ID: <20927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20927
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As [reported][1] by @FRidh, `pkgs.overridePackages` no longer works because
that function is added to the attribute set *after* fixing. Precisely, that
means the `include pkgs` in `allpackages.nix` doesn't pick it up with the
rest of the final fixed package set.

This changes changes `makeExtensibleWithCustomName`, and by extension plain
`makeExtensible` so that the refixer function is added as a final extension
before fixing.

[1]: https://github.com/NixOS/nixpkgs/pull/19496#issuecomment-264695646

###### Things done

Tested manually using `nix-repl`. Should we create an automatic test for this?


CC @nbp for posterity---I don't expect you to have any time for this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20927
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
