From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document .override (old: ...)
Date: Tue, 13 Aug 2019 00:39:38 +0000
Message-ID: <66546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66546
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`.override` for packages has 2 forms: `.override {}` and `.override (old: {})`.

These aren't properly documented in the nixpkgs manual, especially not the latter.

I think it's extra important to document what `old` contains in this case, because it has supriring behaviour:

It lacks e.g. defaulted boolean (`enableX ? true`) flags.

For example for `curl`, https://github.com/NixOS/nixpkgs/blob/f4af5f389925364f05e78445441dd17ef1ba567a/pkgs/tools/networking/curl/default.nix#L5

When you use `curl.override (old: builtins.trace old.zlibSupport ...)` it complains that `zlibSupport` does not exist on `old`. However `old.zlib` exists.

I suspect that what's happening is that only those things are in `old` that were passed from outside, and that `? defaultvalue` arguments are not in there.

This badly surprised me [here](https://github.com/NixOS/nixpkgs/pull/66506/commits/b7dfc72a88dba88a606676b305ae0d36fcf4b274#diff-036410e9211b4336186fc613f7200b12R300) and probably also @oxij [here](https://github.com/NixOS/nixpkgs/pull/56067#issuecomment-520633223).

We should document how it works, and recommend how to handle such cases (e.g. using `old.enableX or true` if the default value in the package is `? true`), or "fix" the fact that default values are not present.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66546
