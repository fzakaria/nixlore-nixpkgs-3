From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.iso_minimal.i686-linux blocking channel again
Date: Thu, 12 Mar 2020 20:46:01 +0000
Message-ID: <82435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82435
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [build](https://hydra.nixos.org/build/114424234) is failing on `/nix/store/5mqkj30x927kvzlx64qym4whm8kg063q-i686-unknown-linux-musl-stage-static-gcc-debug-9.2.0.drv` with the following message:

```
/build/build/./gcc/xgcc -B/build/build/./gcc/ -xc -nostdinc /dev/null -S -o /dev/null -fself-test=../../gcc-9.2.0/gcc/testsuite/selftests
cc1: error: no include path in which to search for stdc-predef.h
cc1: note: self-tests are not enabled in this build
echo timestamp > s-selftest-c
```

Possibly the same issue as https://wiki.debian.org/toolchain/BootstrapIssues#stdc-predef.h_not_found.

Dependency graph:

![Screenshot from 2020-03-12 21-39-16](https://user-images.githubusercontent.com/705123/76565307-924d9f80-64aa-11ea-8802-e0eba51fbd78.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82435
