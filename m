From: "DeimElias" <DeimElias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.connector-x: init at 0.4.5
Date: Sun, 11 Jan 2026 05:42:11 +0000
Message-ID: <478929.c3734056937@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929#issuecomment-3734056937
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260111054211.GfGoFGN_t0xxpSOVj4-RBC00V9bE8EL4afrqc847xZw@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478929`
Commit: `f9b9bdade410e955e7d9f75726357785533584e3`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.connector-x
- python314Packages.connector-x.dist

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- python313Packages.connector-x
- python313Packages.connector-x.dist

---

Error logs: `x86_64-linux`

python314Packages.connector-x
<pre>  cargo:rustc-check-cfg=cfg(Py_3_9)
  cargo:rustc-check-cfg=cfg(Py_3_10)
  cargo:rustc-check-cfg=cfg(Py_3_11)
  cargo:rustc-check-cfg=cfg(Py_3_12)
  cargo:rustc-check-cfg=cfg(Py_3_13)
  cargo:rerun-if-env-changed=PYO3_CROSS
  cargo:rerun-if-env-changed=PYO3_CROSS_LIB_DIR
  cargo:rerun-if-env-changed=PYO3_CROSS_PYTHON_VERSION
  cargo:rerun-if-env-changed=PYO3_CROSS_PYTHON_IMPLEMENTATION
  cargo:rerun-if-env-changed=PYO3_PRINT_CONFIG
  cargo:rerun-if-env-changed=PYO3_USE_ABI3_FORWARD_COMPATIBILITY

  --- stderr
  error: the configured Python interpreter version (3.14) is newer than PyO3&#x27;s maximum supported version (3.13)
  = help: please check if an updated version of PyO3 is available. Current version: 0.22.6
  = help: set PYO3_USE_ABI3_FORWARD_COMPATIBILITY=1 to suppress this check and build anyway using the stable ABI
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;12&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/connectorx-python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>
