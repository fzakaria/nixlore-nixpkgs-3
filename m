From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: refactor replace-workspace-values to reduce code duplication
Date: Sun, 27 Dec 2026 01:40:08 +0000
Message-ID: <596092.c8108886763@nixpkgs.nixlore.dev>
In-Reply-To: <596092@nixpkgs.nixlore.dev>
References: <596092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596092#issuecomment-8108886763
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596092`
Commit: `586c06f963a8e0028e3228734549b8a38ea3c785`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- anytype-cli
- python315Packages.python-flirt
- sapling

  ✅ 17 packages built:

- cargo-minimal-versions
- krakatau2
- tantivy-go
- anytype-heart
- tests.importCargoLock.gitDependency
- tests.importCargoLock.gitDependencyBranch
- tests.importCargoLock.gitDependencyCargoConfig
- tests.importCargoLock.gitDependencyRev
- tests.importCargoLock.gitDependencyTag
- tests.importCargoLock.gitDependencyWorkspaceInheritance
- python314Packages.python-flirt
- tests.importCargoLock.gitDependencyRevNonWorkspaceNestedCrate
- capa (python314Packages.flare-capa)
- flare-floss
- techmino
- netease-cloud-music-gtk
- anytype

---

Error logs: `x86_64-linux`

anytype-cli
<pre>Building subPackage ./cmd/service/uninstall
Building subPackage ./cmd/shell
Building subPackage ./cmd/space
Building subPackage ./cmd/space/join
Building subPackage ./cmd/space/leave
Building subPackage ./cmd/space/list
Building subPackage ./cmd/update
Building subPackage ./cmd/version
Building subPackage ./core
Building subPackage ./core/config
Building subPackage ./core/grpcserver
Building subPackage ./core/output
Building subPackage ./core/serviceprogram
Building subPackage ./core/updatecheck
buildPhase completed in 4 minutes 7 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
/build/go-build2942374357/b001/create.test: error while loading shared libraries: libzstd.so.1: cannot open shared object file: No such file or directory
FAIL	github.com/anyproto/anytype-cli/cmd/auth/apikey/create	0.001s
FAIL</pre>

python315Packages.python-flirt
<pre>  cargo:rustc-check-cfg=cfg(Py_3_13)
  cargo:rustc-check-cfg=cfg(Py_3_14)
  cargo:rustc-check-cfg=cfg(Py_3_15)
  cargo:rerun-if-env-changed=PYO3_CROSS
  cargo:rerun-if-env-changed=PYO3_CROSS_LIB_DIR
  cargo:rerun-if-env-changed=PYO3_CROSS_PYTHON_VERSION
  cargo:rerun-if-env-changed=PYO3_CROSS_PYTHON_IMPLEMENTATION
  cargo:rerun-if-env-changed=PYO3_PRINT_CONFIG
  cargo:rerun-if-env-changed=PYO3_USE_ABI3_FORWARD_COMPATIBILITY

  --- stderr
  error: the configured Python version (3.15) is newer than PyO3&#x27;s maximum supported version (3.14)
  = help: this package is being built with PyO3 version 0.27.2
  = help: check https://crates.io/crates/pyo3 for the latest PyO3 version available
  = help: updating this package to the latest version of PyO3 may provide compatibility with this Python version
  = help: set PYO3_USE_ABI3_FORWARD_COMPATIBILITY=1 to suppress this check and build anyway using the stable ABI
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.15-64bit&quot; PYO3_PYTHON=&quot;/nix/store/zrkyi8sbqcj61bfqqfij3xab7gsg71zm-python3-3.15.3/bin/python3.15&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/zrkyi8sbqcj61bfqqfij3xab7gsg71zm-python3-3.15.3/bin/python3.15&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;11&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/pyflirt/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

sapling
<pre>    |         ^^^^^ the lifetime is elided here
...
433 |     ) -&gt; crate::Result&lt;log::LogLookupIter&gt; {
    |                        ^^^^^^^^^^^^^^^^^^ the same lifetime is hidden here
    |
    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `&#x27;_` for type paths
    |
433 |     ) -&gt; crate::Result&lt;log::LogLookupIter&lt;&#x27;_&gt;&gt; {
    |                                          ++++

    Building [========&gt;                ] 312/784: url, libz-sys(build), libng…
    Building [========&gt;                ] 313/784: url, libz-sys(build), libng…
    Building [=========&gt;               ] 314/784: libz-sys(build), libnghttp2…
    Building [=========&gt;               ] 315/784: libz-sys(build), libnghttp2…
    Building [=========&gt;               ] 316/784: libz-sys(build), libnghttp2…
warning: `sapling-indexedlog` (lib) generated 14 warnings (run `cargo fix --lib -p sapling-indexedlog` to apply 14 suggestions)
    Building [=========&gt;               ] 317/784: libz-sys(build), libnghttp2…
    Building [=========&gt;               ] 318/784: libnghttp2-sys(build)
error: compilation of Rust target &#x27;hgmain&#x27; failed</pre>
