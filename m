From: "loynoir" <loynoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [feat] NixOS virtual machines asynchrounous test library
Date: Fri, 18 Dec 2026 03:24:05 +0000
Message-ID: <604045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604045
X-GitHub-Login: loynoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218032405.eqTAPNHtCHPpsi9L8gXbrnL0coeFB7Cx0CPDiWh8CGM@z>

## feat

NixOS virtual machines asynchrounous test library

## description

https://nix.dev/tutorials/nixos/integration-testing-using-virtual-machines.html#minimal-example

`runNixOSTest` `testScript` seems must be sync python
```python
machine.wait_for_unit("default.target")
machine.succeed("su -- alice -c 'expensive cmd args'")
machine.fail("su -- root -c 'expensive cmd args'")
```
Would be nice if

- provide asynchrounous test library with async method

- able to write async test in like normal project

- able to combine `build.rs` with `schemars` to render compile time variable instead of `pkgs.replaceVars` `key = "@key@"`
```rust
use nixos_test::Machine;
use std::sync::LazyLock;
use tokio::sync::{Mutex, OnceCell};

static MACHINE: LazyLock<Mutex<Machine>> = LazyLock::new(|| Mutex::new(Machine::new()));
static DEFAULT_TARGET: LazyLock<OnceCell<()>> = LazyLock::new(OnceCell::new);

async fn ensure_default_target() {
    DEFAULT_TARGET
        .get_or_init(|| async {
            MACHINE.lock().await.wait_for_unit("default.target").await;
        })
        .await;
}

#[tokio::test]
async fn wait_for_default_target() {
    ensure_default_target().await;
}

#[tokio::test]
async fn alice_has_firefox() {
    ensure_default_target().await;
    MACHINE.lock().await.succeed("su -- alice -c 'expensive cmd args'").await;
}

#[tokio::test]
async fn root_has_no_firefox() {
    ensure_default_target().await;
    MACHINE.lock().await.fail("su -- root -c 'expensive cmd args'").await;
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604045
