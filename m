From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: refactor replace-workspace-values to reduce code duplication
Date: Thu, 24 Dec 2026 11:59:09 +0000
Message-ID: <596092.c8032129733@nixpkgs.nixlore.dev>
In-Reply-To: <596092@nixpkgs.nixlore.dev>
References: <596092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596092#issuecomment-8032129733
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224115909.lAPi8z5SJuUZmneYaL9yvVXMNEMh0DorGuq11jxrFOY@z>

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

- krakatau2
- cargo-minimal-versions
- python314Packages.python-flirt
- anytype-heart
- tantivy-go
- capa (python314Packages.flare-capa)
- flare-floss
- tests.importCargoLock.gitDependencyCargoConfig
- tests.importCargoLock.gitDependencyRev
- tests.importCargoLock.gitDependency
- tests.importCargoLock.gitDependencyTag
- tests.importCargoLock.gitDependencyBranch
- tests.importCargoLock.gitDependencyWorkspaceInheritance
- tests.importCargoLock.gitDependencyRevNonWorkspaceNestedCrate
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
buildPhase completed in 1 minutes 23 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
/build/go-build3396241226/b001/create.test: error while loading shared libraries: libzstd.so.1: cannot open shared object file: No such file or directory
FAIL	github.com/anyproto/anytype-cli/cmd/auth/apikey/create	0.000s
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
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.15-64bit&quot; PYO3_PYTHON=&quot;/nix/store/zrkyi8sbqcj61bfqqfij3xab7gsg71zm-python3-3.15.3/bin/python3.15&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/zrkyi8sbqcj61bfqqfij3xab7gsg71zm-python3-3.15.3/bin/python3.15&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;10&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/pyflirt/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

sapling
<pre>     |

    Building [========&gt;                ] 313/784: url, sha2, regex-automata, …
   Compiling num_cpus v1.17.0
    Building [=========&gt;               ] 314/784: url, sha2, regex-automata, …
For more information about this error, try `rustc --explain E0425`.
    Building [=========&gt;               ] 314/784: url, sha2, regex-automata, …
error: could not compile `zstd-safe` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...
    Building [=========&gt;               ] 315/784: url, sha2, regex-automata, …
    Building [=========&gt;               ] 316/784: url, sha2, regex-automata, …
    Building [=========&gt;               ] 317/784: url, sha2, regex-automata, …
    Building [=========&gt;               ] 318/784: sha2, regex-automata, libz-…
    Building [=========&gt;               ] 319/784: regex-automata, libz-sys(bu…
    Building [=========&gt;               ] 320/784: regex-automata, libz-sys(bu…
    Building [=========&gt;               ] 321/784: libz-sys(build), libnghttp2…
    Building [=========&gt;               ] 322/784: libnghttp2-sys(build), sapl…
warning: `sapling-indexedlog` (lib) generated 14 warnings (run `cargo fix --lib -p sapling-indexedlog` to apply 14 suggestions)
    Building [=========&gt;               ] 323/784: libnghttp2-sys(build)
error: compilation of Rust target &#x27;hgmain&#x27; failed</pre>

Failures exist on Hydra.
