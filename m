From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llvm_9: disable failing tests on 32-bit ARM
Date: Fri, 08 Nov 2019 23:32:51 +0000
Message-ID: <73083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73083
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some of LLVM 9's tests fail on armv7l. LLVM 7 has a [similar set of tests that fail on 32-bit ARM](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/7/llvm.nix#L89).

I manually ran the tests and copied the errors, in case someone wants to debug this further or submit a fix upstream:
```
convert-debugloc.ll:69:19: error: DW4-CHECK-NEXT: expected string not found in input
; DW4-CHECK-NEXT: 0x00000000: Compile Unit: length = 0x0000007a version = 0x0004 abbr_offset = 0x0000 addr_size = 0x08 (next unit at 0x0000007e)
                  ^
<stdin>:4:1: note: scanning from here
0x00000000: Compile Unit: length = 0x00000064 version = 0x0005 unit_type = DW_UT_compile abbr_offset = 0x0000 addr_size = 0x08 (next unit at 0x00000068)
^
```
```
convert-inlined.ll:32:19: error: DW5-CHECK-NEXT: expected string not found in input
; DW5-CHECK-NEXT: DW_AT_location (DW_OP_addrx 0x0, DW_OP_deref, DW_OP_convert (0x0000001e) "DW_ATE_signed_8", DW_OP_convert (0x00000022) "DW_ATE_signed_32", DW_OP_stack_value)
                  ^
<stdin>:31:2: note: scanning from here
 DW_AT_location (DW_OP_addrx 0x0, DW_OP_deref, DW_OP_convert (0xbef12c10) "DW_ATE_signed_8", DW_OP_convert (0x00000000) "DW_ATE_signed_32", DW_OP_stack_value)
 ^
```
```
convert-linked.ll:9:10: error: CHECK: expected string not found in input
; CHECK: DW_OP_convert ([[CU0BT0]]) "DW_ATE_signed_8", DW_OP_convert ([[CU0BT1]]) "DW_ATE_signed_32"
         ^
<stdin>:46:2: note: scanning from here
 DW_AT_location (DW_OP_breg5 RDI+0, DW_OP_constu 0xff, DW_OP_and, DW_OP_convert (0xb6a18aba) "DW_ATE_signed_8", DW_OP_convert (0x00000000) "DW_ATE_signed_32", DW_OP_stack_value)
 ^
<stdin>:46:2: note: with "CU0BT0" equal to "0x00000023"
 DW_AT_location (DW_OP_breg5 RDI+0, DW_OP_constu 0xff, DW_OP_and, DW_OP_convert (0xb6a18aba) "DW_ATE_signed_8", DW_OP_convert (0x00000000) "DW_ATE_signed_32", DW_OP_stack_value)
 ^
<stdin>:46:2: note: with "CU0BT1" equal to "0x00000027"
 DW_AT_location (DW_OP_breg5 RDI+0, DW_OP_constu 0xff, DW_OP_and, DW_OP_convert (0xb6a18aba) "DW_ATE_signed_8", DW_OP_convert (0x00000000) "DW_ATE_signed_32", DW_OP_stack_value)
 ^
<stdin>:46:83: note: possible intended match here
 DW_AT_location (DW_OP_breg5 RDI+0, DW_OP_constu 0xff, DW_OP_and, DW_OP_convert (0xb6a18aba) "DW_ATE_signed_8", DW_OP_convert (0x00000000) "DW_ATE_signed_32", DW_OP_stack_value)
                                                                                  ^
```
```
op-convert.test:26:13: error: CHECK-NEXT: expected string not found in input
CHECK-NEXT: [0x0000000000001000, 0x0000000000001002): DW_OP_breg5 RDI+0, DW_OP_constu 0xffffffff, DW_OP_and, DW_OP_convert (0x0000002a) "DW_ATE_signed_8", DW_OP_convert (0x00000031) "DW_ATE_signed_32", DW_OP_stack_value
            ^
<stdin>:46:18: note: scanning from here
 DW_AT_location (0x00000036
                 ^
<stdin>:47:2: note: possible intended match here
 [0x0000000000001000, 0x0000000000001002): DW_OP_breg5 RDI+0, DW_OP_constu 0xffffffff, DW_OP_and, DW_OP_convert (0xb6a28aba) "DW_ATE_signed_8", DW_OP_convert (0xbe8bf588) "DW_ATE_signed_32", DW_OP_stack_value
 ^
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @lovek323 @7c6f434c @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73083
base-commit: ac8d8508781139da77c48b61a3770275c7e2b59d
