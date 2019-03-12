From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm-7.0.1 fails tests on armv7
Date: Tue, 12 Mar 2019 00:14:31 +0000
Message-ID: <57472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57472
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to build llvm-7.0.1 on my armv7 machine, I get the following error during the test phase:
```
********************
Failing Tests (6):
    LLVM :: DebugInfo/X86/debug_addr.ll
    LLVM :: tools/llvm-dwarfdump/X86/debug_addr.s
    LLVM :: tools/llvm-dwarfdump/X86/debug_addr_address_size_mismatch.s
    LLVM :: tools/llvm-dwarfdump/X86/debug_addr_dwarf4.s
    LLVM :: tools/llvm-dwarfdump/X86/debug_addr_unsupported_version.s
    LLVM :: tools/llvm-dwarfdump/X86/debug_addr_version_mismatch.s

  Expected Passes    : 25790
  Expected Failures  : 161
  Unsupported Tests  : 1042
  Unexpected Failures: 6
```
Looking around, I see quite a few changes to llvm recently (also the aarch64 failure in #56245).

Ideas? Are these tests expected to fail?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57472
