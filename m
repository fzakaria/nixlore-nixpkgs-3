From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android prebuilt: Can't run cross compiled hello
Date: Wed, 28 Mar 2018 00:55:27 +0000
Message-ID: <37956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37956
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
# default.nix
import <nixpkgs> {
  localSystem.system = "x86_64-linux";
  crossSystem = (import <nixpkgs/lib>).systems.examples.aarch64-android-prebuilt;
}
```
```bash
$ nix run nixpkgs.qemu -c qemu-aarch64 $(nix-build --no-out-link -A hello)/bin/hello

/nix/store/jwvjz8m1pz720gifc90z66w6pk9hxjg6-android-ndk-r10e/libexec/android-ndk-r10e/platforms/android-21/arch-arm64/usr//lib/ld-linux-aarch64.so.1: No such file or directory
```
/cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37956
