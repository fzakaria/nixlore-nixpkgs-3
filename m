From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cmake: Remove bash-ism in setup-hook.sh
Date: Mon, 07 Jul 2014 13:14:57 +0000
Message-ID: <3204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3204
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: This will trigger quite a number of rebuilds, as CMake is a fairly central package. I have tested it with `gtest`, and `openimageio`.

This commit fixes the following error message:

```
...cmake.../nix-support/setup-hook: line 50: [: -v: unary operator expected
```

This error appears when using cmake in a `myEnvFun` package that is sourced into an existing shell session.

---

We only want to set `configurePhase` if it hasn't been set before. A user could
wish to specify an empty configure phase by setting `configurePhase=""`.  So, a
test for _empty_ is insufficient.

Bash offers `[[ -v` for that purpose.  However, this only works in the double
brackets `[[`, and it only works in bash.

In the classic bourne shell we can use parameter substitutions for this
purpose. `${parameter=default}` will assign `default` to the variable
`parameter` if and only if `parameter` has not been set before.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3204
base-commit: e497265b72f423125118636397f6eb738a249c47
