From: "esibun" <esibun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: waytator
Date: Sat, 26 Dec 2026 21:11:38 +0000
Message-ID: <607771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607771
X-GitHub-Login: esibun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

- Add waytator from nixpkgs unstable to system packages

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358684361

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/zr4nl5jmvrvv9xisj1sv8j99gfw1n7i3-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
applying patch /nix/store/a5g5jlm1y662jgb11pv9bxj7saf25fg5-verbose-assert.patch
patching file tests/tests.rs
applying patch /nix/store/1j7s2wyka632h20dkl529p9a1nyykv7h-fix-errors-test.patch
patching file tests/tests.rs
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/gifski-1.34.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 2 --target x86_64-unknown-linux-gnu --offline --profile release --features=video
   Compiling libc v0.2.174
   Compiling crossbeam-utils v0.8.21
   Compiling proc-macro2 v1.0.95
   Compiling glob v0.3.2
   Compiling clang-sys v1.8.1
   Compiling unicode-ident v1.0.18
   Compiling minimal-lexical v0.2.1
   Compiling regex-syntax v0.8.5
   Compiling syn v1.0.109
   Compiling cfg-if v1.0.1
   Compiling memchr v2.7.5
   Compiling nom v7.1.3
   Compiling regex-automata v0.4.9
   Compiling libloading v0.8.8
   Compiling quote v1.0.40
   Compiling shlex v1.3.0
   Compiling bindgen v0.64.0
   Compiling regex v1.11.1
   Compiling cexpr v0.6.0
   Compiling peeking_take_while v0.1.2
   Compiling bytemuck v1.23.1
   Compiling lazycell v1.3.0
   Compiling bitflags v1.3.2
   Compiling rustc-hash v1.1.0
   Compiling lazy_static v1.5.0
   Compiling rgb v0.8.51
   Compiling cc v1.2.29
   Compiling num_cpus v1.17.0
   Compiling crossbeam-epoch v0.9.18
   Compiling rayon-core v1.12.1
   Compiling pkg-config v0.3.32
   Compiling crossbeam-deque v0.8.6
   Compiling crc32fast v1.5.0
   Compiling autocfg v1.5.0
   Compiling utf8parse v0.2.2
   Compiling anstyle-parse v0.2.7
   Compiling num-traits v0.2.19
   Compiling ffmpeg-sys-next v6.1.0 (https://github.com/kornelski/rust-ffmpeg-sys-1?rev=fd5784d645df2ebe022a204ac36582074da1edf7#fd5784d6)
   Compiling colorchoice v1.0.4
   Compiling anstyle v1.0.11
   Compiling zlib-rs v0.5.1
   Compiling anstyle-query v1.1.3
   Compiling is_terminal_polyfill v1.70.1
   Compiling either v1.15.0
   Compiling rayon v1.10.0
   Compiling libz-rs-sys v0.5.1
   Compiling anstream v0.6.19
   Compiling crossbeam-channel v0.5.15
   Compiling ffmpeg-next v6.1.1
   Compiling strsim v0.11.1
   Compiling weezl v0.1.10
   Compiling imgref v1.11.0
   Compiling clap_lex v0.7.5
   Compiling clap_builder v4.5.41
   Compiling gif v0.13.3
   Compiling flate2 v1.1.2
   Compiling thread_local v1.1.9
   Compiling arrayvec v0.7.6
   Compiling once_cell v1.21.3
error[E0609]: no field `streams` on type `sys::AVFormatContext`
  --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/stream/stream.rs:20:35
   |
20 |         *(*self.context.as_ptr()).streams.add(self.index)
   |                                   ^^^^^^^ unknown field
   |
   = note: available field is: `_address`

error[E0609]: no field `streams` on type `sys::AVFormatContext`
  --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/stream/stream_mut.rs:27:39
   |
27 |         *(*self.context.as_mut_ptr()).streams.add(self.index)
   |                                       ^^^^^^^ unknown field
   |
   = note: available field is: `_address`

error[E0609]: no field `chapters` on type `sys::AVFormatContext`
  --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/chapter/chapter.rs:19:35
   |
19 |         *(*self.context.as_ptr()).chapters.add(self.index)
   |                                   ^^^^^^^^ unknown field
   |
   = note: available field is: `_address`

error[E0609]: no field `chapters` on type `sys::AVFormatContext`
  --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/chapter/chapter_mut.rs:29:39
   |
29 |         *(*self.context.as_mut_ptr()).chapters.add(self.index)
   |                                       ^^^^^^^^ unknown field
   |
   = note: available field is: `_address`

error[E0609]: no field `pb` on type `sys::AVFormatContext`
  --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/destructor.rs:27:44
   |
27 |                     avio_close((*self.ptr).pb);
   |                                            ^^ unknown field
   |
   = note: available field is: `_address`

error[E0609]: no field `iformat` on type `sys::AVFormatContext`
  --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/input.rs:42:50
   |
42 |             format::Input::wrap((*self.as_ptr()).iformat as *mut AVInputFormat)
   |                                                  ^^^^^^^ unknown field
   |
   = note: available field is: `_address`

error[E0609]: no field `probe_score` on type `sys::AVFormatContext`
  --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/input.rs:99:35
   |
99 |         unsafe { (*self.as_ptr()).probe_score }
   |                                   ^^^^^^^^^^^ unknown field
   |
   = note: available field is: `_address`

error[E0609]: no field `oformat` on type `sys::AVFormatContext`
  --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/output.rs:43:51
   |
43 |             format::Output::wrap((*self.as_ptr()).oformat as *mut AVOutputFormat)
   |                                                   ^^^^^^^ unknown field
   |
   = note: available field is: `_address`

error[E0609]: no field `nb_streams` on type `sys::AVFormatContext`
  --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/output.rs:87:46
   |
87 |             let index = (*self.ctx.as_ptr()).nb_streams - 1;
   |                                              ^^^^^^^^^^ unknown field
   |
   = note: available field is: `_address`

error[E0609]: no field `nb_chapters` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/output.rs:121:56
    |
121 |                 let mut nb_chapters = (*self.as_ptr()).nb_chapters as i32;
    |                                                        ^^^^^^^^^^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `chapters` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/output.rs:125:47
    |
125 |                     &mut (*self.as_mut_ptr()).chapters as *mut _ as *mut libc::c_void,
    |                                               ^^^^^^^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `nb_chapters` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/output.rs:131:42
    |
131 |                     (*self.as_mut_ptr()).nb_chapters = nb_chapters as u32;
    |                                          ^^^^^^^^^^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `nb_chapters` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/output.rs:132:54
    |
132 |                     let index = (*self.ctx.as_ptr()).nb_chapters - 1;
    |                                                      ^^^^^^^^^^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `metadata` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/output.rs:155:34
    |
155 |             (*self.as_mut_ptr()).metadata = dictionary.disown();
    |                                  ^^^^^^^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `nb_streams` on type `sys::AVFormatContext`
  --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/common.rs:42:35
   |
42 |         unsafe { (*self.as_ptr()).nb_streams }
   |                                   ^^^^^^^^^^ unknown field
   |
   = note: available field is: `_address`

error[E0609]: no field `bit_rate` on type `sys::AVFormatContext`
  --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/common.rs:80:35
   |
80 |         unsafe { (*self.as_ptr()).bit_rate }
   |                                   ^^^^^^^^ unknown field
   |
   = note: available field is: `_address`

error[E0609]: no field `duration` on type `sys::AVFormatContext`
  --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/common.rs:84:35
   |
84 |         unsafe { (*self.as_ptr()).duration }
   |                                   ^^^^^^^^ unknown field
   |
   = note: available field is: `_address`

error[E0609]: no field `nb_chapters` on type `sys::AVFormatContext`
  --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/common.rs:89:35
   |
89 |         unsafe { (*self.as_ptr()).nb_chapters }
   |                                   ^^^^^^^^^^^ unknown field
   |
   = note: available field is: `_address`

error[E0609]: no field `metadata` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/common.rs:127:55
    |
127 |         unsafe { DictionaryRef::wrap((*self.as_ptr()).metadata) }
    |                                                       ^^^^^^^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `nb_chapters` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/common.rs:316:57
    |
316 |             if self.current >= (*self.context.as_ptr()).nb_chapters {
    |                                                         ^^^^^^^^^^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `nb_chapters` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/common.rs:328:51
    |
328 |             let length = (*self.context.as_ptr()).nb_chapters as usize;
    |                                                   ^^^^^^^^^^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `nb_chapters` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/common.rs:359:57
    |
359 |             if self.current >= (*self.context.as_ptr()).nb_chapters {
    |                                                         ^^^^^^^^^^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `nb_chapters` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/context/common.rs:374:51
    |
374 |             let length = (*self.context.as_ptr()).nb_chapters as usize;
    |                                                   ^^^^^^^^^^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `pb` on type `sys::AVFormatContext`
  --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/mod.rs:92:49
   |
92 |                 0 => match avio_open(&mut (*ps).pb, path.as_ptr(), AVIO_FLAG_WRITE) {
   |                                                 ^^ unknown field
   |
   = note: available field is: `_address`

error[E0609]: no field `pb` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/mod.rs:140:49
    |
140 |                 0 => match avio_open(&mut (*ps).pb, path.as_ptr(), AVIO_FLAG_WRITE) {
    |                                                 ^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `interrupt_callback` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/mod.rs:206:15
    |
206 |         (*ps).interrupt_callback = interrupt::new(Box::new(closure)).interrupt;
    |               ^^^^^^^^^^^^^^^^^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `pb` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/mod.rs:228:45
    |
228 |             0 => match avio_open(&mut (*ps).pb, path.as_ptr(), AVIO_FLAG_WRITE) {
    |                                             ^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `pb` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/mod.rs:250:32
    |
250 |                     &mut (*ps).pb,
    |                                ^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `pb` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/mod.rs:282:45
    |
282 |             0 => match avio_open(&mut (*ps).pb, path.as_ptr(), AVIO_FLAG_WRITE) {
    |                                             ^^ unknown field
    |
    = note: available field is: `_address`

error[E0609]: no field `pb` on type `sys::AVFormatContext`
   --> /build/gifski-1.34.0-vendor/source-registry-0/ffmpeg-next-6.1.1/src/format/mod.rs:311:32
    |
311 |                     &mut (*ps).pb,
    |                                ^^ unknown field
    |
    = note: available field is: `_address`

For more information about this error, try `rustc --explain E0609`.
error: could not compile `ffmpeg-next` (lib) due to 30 previous errors
warning: build failed, waiting for other jobs to finish...
```

### Additional context

Also tried stable (nixos-26.11), is also failing on the same dependency, but there are no Hydra builds corresponding to the failure.  This is an issue with `gifski`; that hydra build failure is here: https://hydra.nixos.org/build/358558791 but that package doesn't have a listed maintainer.

Looks like this may be patchable until upstream pushes a new release.

Related: https://github.com/ImageOptim/gifski/issues/385

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 26.11 (Zokor), 26.11.20261219.278fc09`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/cwc0zxh54v8rv5n9lybs5zvj2bflx1jd-source`

### Notify maintainers

@74k1 
@reo101 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607771
