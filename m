From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why don't apple_sdk frameworks use __propagatedImpureHostDeps?
Date: Wed, 21 Aug 2019 05:12:30 +0000
Message-ID: <67166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67166
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the Apple frameworks we use (such as Security.framework and CoreFoundation.framework; I'm not sure what else is included here) require impurely linking against the system-provided version. This can be a problem when trying to build in the sandbox.

My local `/etc/nix/nix.conf` file was discovered to have `extra-sandbox-paths = /System/Library/Frameworks /System/Library/PrivateFrameworks /usr/lib /private/tmp /private/var/tmp /usr/bin/env`, I have no idea where this came from, but my laptop's version was missing that, and was subsequently unable to run `nix-review` on a PR because the build process invoked tools linking against Security.framework and CoreFoundation.framework.

In a quick experiment, `__impureHostDeps` looks like it can be used to declare that that we need access to these frameworks regardless of `nix.conf` (well, it looks like there's an undocumented setting that controls what prefixes you can use on entries in `__impureHostDeps`, but since it's undocumented, nobody should be changing the defaults). I tried with the following file:
```nix
{ pkgs ? import <nixpkgs> {}}:

pkgs.runCommandNoCC "foo" {
  __impureHostDeps = [
    "/System/Library/Frameworks/Security.framework/Versions/A/Security"
    "/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation"
  ];
} ''
  ${pkgs.cargo}/bin/cargo --version
''
```
This was built with `nix-build --option sandbox true ./foo.nix` (after having commented out the `extra-sandbox-paths` line in `/etc/nix/nix.conf`).

Without the `__impureHostDeps` this fails to invoke `cargo`, but with them it's able to invoke it just fine (note: it still fails because it didn't produce `$out`, but that's to be expected).

Given this, why don't our applicable `apple_sdk` frameworks (such as `darwin.apple_sdk.frameworks.Security`) declare `__propagatedImpureHostDeps` that include the applicable paths? That way I don't need to have `extra-sandbox-paths` defined.

One annoyance is the fact that `__impureHostDeps` apparently needs to reference files, it can't reference directories, but we only need access to the the library itself, not the rest of the framework, so that should be ok (and in 18 years Apple has never made use of the framework versioning feature so `Versions/A` should remain reliable).

I haven't actually tested `__propagatedImpureHostDeps` but from the name I have to assume it will work. We may need to do something silly though like have the framework itself include a separate `propagatedTargetBuildInput` that's a shim derivation that actually defines `__propagatedImpureHostDeps`.

---

Alternatively we could modify `stdenv.__extraImpureHostDeps` to just include the frameworks directly, but that will then add them to the `__impureHostDeps` of every single `stdenv.mkDerivation` even if they don't use the frameworks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67166
