From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation for mkDerivation
Date: Fri, 16 Sep 2016 22:16:16 +0000
Message-ID: <18678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18678
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a year of using NixOS, `stdenv.mkDerivation` is still something of a mystery to me. I only know how to use it by copying examples from other packages.

Is there documentation somewhere - most importantly, a list of _all_ of the arguments that `mkDerivation` accepts, and what each of them does?

(And if it does already exist, how can we make it more discoverable?)

I can see some of them in [`pkgs/stdenv/generic/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/default.nix#L92-L109):

```
  # Add a utility function to produce derivations that use this
  # stdenv and its shell.
  mkDerivation =
    { buildInputs ? []
    , nativeBuildInputs ? []
    , propagatedBuildInputs ? []
    , propagatedNativeBuildInputs ? []
    , crossConfig ? null
    , meta ? {}
    , passthru ? {}
    , pos ? null # position used in error messages and for meta.position
    , separateDebugInfo ? false
    , outputs ? [ "out" ]
    , __impureHostDeps ? []
    , __propagatedImpureHostDeps ? []
    , sandboxProfile ? ""
    , propagatedSandboxProfile ? ""
    , ... } @ attrs:
```

But clearly that arg list isn't complete - for example, it doesn't contain `src`, or any of the build phases.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18678
