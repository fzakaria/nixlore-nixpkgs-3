From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rls: fails to compile
Date: Mon, 29 Jul 2019 10:25:40 +0000
Message-ID: <65549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65549
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`clippy_lints`, a dependency of `rls`, fails to compile.

`rustracer` also fails to compile but because of test failures so maybe I should make a separate issue for it? although it might be the same problem (e.g. the compiler version)

**To Reproduce**
```console
$ nix-build -A rls
```
Log tail
```
error[E0412]: cannot find type `Def` in module `def`
   --> /build/rls-1.35.0-vendor/clippy_lints/src/misc.rs:613:57
    |
613 | fn non_macro_local(cx: &LateContext<'_, '_>, def: &def::Def) -> bool {
    |                                                         ^^^ not found in `def`
help: there is an enum variant `rustc::hir::TyKind::Def` and 3 others; try using the variant's enum
    |
613 | fn non_macro_local(cx: &LateContext<'_, '_>, def: &rustc::hir::TyKind) -> bool {
    |                                                    ^^^^^^^^^^^^^^^^^^
613 | fn non_macro_local(cx: &LateContext<'_, '_>, def: &rustc::hir::def::Res) -> bool {
    |                                                    ^^^^^^^^^^^^^^^^^^^^
613 | fn non_macro_local(cx: &LateContext<'_, '_>, def: &rustc_mir::util::liveness::DefUse) -> bool {
    |                                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error[E0107]: wrong number of lifetime arguments: expected 0, found 1
   --> /build/rls-1.35.0-vendor/clippy_lints/src/redundant_clone.rs:337:69
    |
337 |     fn visit_local(&mut self, local: &mir::Local, ctx: PlaceContext<'tcx>, _: mir::Location) {
    |                                                                     ^^^^ unexpected lifetime argument

error: aborting due to 29 previous errors

Some errors have detailed explanations: E0107, E0412, E0432, E0433.
For more information about an error, try `rustc --explain E0107`.
error: Could not compile `clippy_lints`.
warning: build failed, waiting for other jobs to finish...
error: build failed
builder for '/nix/store/3giszzwvvpkny50jxgfdz81y5247n27f-rls-1.35.0.drv' failed with exit code 101
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.2, NixOS, 19.09 (Loris)`
 - multi-user?: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173193.112f522d48c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- rls

# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65549
