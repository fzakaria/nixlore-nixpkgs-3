From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium fails to build when NaCl is enabled
Date: Thu, 17 Mar 2016 06:10:11 +0000
Message-ID: <13983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13983
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: Linux cstrahan-mbp-nixos 4.4.4 #1-NixOS SMP Thu Mar 3 23:10:04 UTC 2016 x86_64 GNU/Linux
- System: 16.09pre-git (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre78286.0bf8a1a
## Describe your issue here

Chromium fails to build when NaCl is enabled.
### Expected result

Should build successfully.
### Actual result

```
ninja: Entering directory `out/Release'
[1/3] CC obj/sandbox/linux/suid/chrome_sandbox.sandbox.o
[2/3] CC obj/sandbox/linux/suid/chrome_sandbox.process_util_linux.o
[3/3] LINK chrome_sandbox
ninja: Entering directory `out/Release'
ninja: error: '../../native_client/toolchain/linux_x86/pnacl_newlib/pnacl_newlib.json', needed by 'gen/tc_irt/lib64/libppapi_proxy_nacl.a', missing and no known rule to make it
```
### Steps to reproduce

Set `enableNaCl = true` when building Chromium.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13983
