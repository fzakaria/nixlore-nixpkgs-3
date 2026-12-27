From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rquickshare
Date: Sun, 27 Dec 2026 10:20:03 +0000
Message-ID: <607981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607981
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227102003.WTobYYABSbHpL3U7xvYsrH-Je2VIYBpXQOojjPEK8P0@z>

### Nixpkgs version

- Unstable (27.05) — commit `08188e7` (`nixos-system-cleboost-sage-27.05.20261226.08188e7`)

### Steps to reproduce

Build `pkgs.rquickshare` (`0.11.5`) on `x86_64-linux`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358708685

### Relevant log output
```shell
error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/rquickshare-0.11.5-vendor/source-registry-0/bluer-0.17.3/src/adv.rs:310:15
    |
310 |         proxy.method_call(MANAGER_INTERFACE, "RegisterAdvertisement", (name.clone(), PropMap::new())).await?;
    |               ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `dbus::nonblock::Proxy::<'a, C>::method_call`
   --> /build/rquickshare-0.11.5-vendor/source-registry-0/dbus-0.9.7/src/nonblock.rs:537:35
    |
537 |     pub fn method_call<'i, 'm, R: ReadAll + 'static, A: AppendAll, I: Into<Interface<'i>>, M: Into<Member<'m>>>(&self, i: I, m: M, ...
    |                                   ^^^^^^^ required by this bound in `Proxy::<'a, C>::method_call`

For more information about this error, try `rustc --explain E0277`.
error: could not compile `bluer` (lib) due to 19 previous errors
```
### Additional context

The vendored `bluer-0.17.3` crate fails to compile with the current Rust toolchain due to the never-type fallback / type-inference change tracked in `rust-lang/rust#148922`.

Explicitly annotating `()` on the affected `call_method` / `method_call` calls in `bluer-0.17.3` fixes the build.

Upstream issue: https://github.com/Martichou/rquickshare/issues/459

### System metadata

- system: `x86_64-linux`
- host os: `Linux`
- nixpkgs: `27.05.20261226.08188e7`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607981
