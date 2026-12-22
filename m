From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: fleet
Date: Tue, 22 Dec 2026 01:51:00 +0000
Message-ID: <605810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605810
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

ae4541ea869b892618dc1ab851f5559c833a22ff

### Introduction

Building **fleet** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A fleet && nix-build '<nixpkgs>' -A fleet --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#fleet && nix build nixpkgs#fleet --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A fleet)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#fleet)
```
### Diffoscope log
```console
--- /nix/store/d4a8w9ji5il2r0qvm1gqfir3axskbmq6-fleet-4.92.1
+++ /nix/store/d4a8w9ji5il2r0qvm1gqfir3axskbmq6-fleet-4.92.1.check
│   --- /nix/store/d4a8w9ji5il2r0qvm1gqfir3axskbmq6-fleet-4.92.1/bin
├── +++ /nix/store/d4a8w9ji5il2r0qvm1gqfir3axskbmq6-fleet-4.92.1.check/bin
│ │   --- /nix/store/d4a8w9ji5il2r0qvm1gqfir3axskbmq6-fleet-4.92.1/bin/fleet
│ ├── +++ /nix/store/d4a8w9ji5il2r0qvm1gqfir3axskbmq6-fleet-4.92.1.check/bin/fleet
│ │ ├── objdump --line-numbers --disassemble --demangle --reloc --no-show-raw-insn --section=.text {}
│ │ │ @@ -2998667,15 +2998667,15 @@
│ │ │   movups %xmm15,0x20(%rsi)
│ │ │   movups %xmm15,0x28(%rsi)
│ │ │   lea    0x23f3584(%rip),%rsi
│ │ │   mov    %rsi,0x40(%rsp)
│ │ │   movq   $0x1d,0x48(%rsp)
│ │ │   movq   $0x39a,0x50(%rsp)
│ │ │   movl   $0x124,0x58(%rsp)
│ │ │ + movabs $0xee2bbbd4b,%rsi
│ │ │ - movabs $0xee2a53751,%rsi
│ │ │   mov    %rsi,0x68(%rsp)
│ │ │   mov    %rdx,0x70(%rsp)
│ │ │   mov    $0x48,%eax
│ │ │   lea    0x523107a(%rip),%rbx
│ │ │   mov    $0x1,%ecx
│ │ │   call   42aae0 <runtime.mallocgcSmallScanNoHeaderSC7>
│ │ │   mov    0x28(%rsp),%rdx
│ │ │ @@ -2998857,15 +2998857,15 @@
│ │ │   movups %xmm15,0x20(%rsi)
│ │ │   movups %xmm15,0x28(%rsi)
│ │ │   lea    0x241c6bf(%rip),%rsi
│ │ │   mov    %rsi,0x40(%rsp)
│ │ │   movq   $0x22,0x48(%rsp)
│ │ │   movq   $0xbbc7,0x50(%rsp)
│ │ │   movl   $0x124,0x58(%rsp)
│ │ │ + movabs $0xee2bbbd4b,%rsi
│ │ │ - movabs $0xee2a53750,%rsi
│ │ │   mov    %rsi,0x68(%rsp)
│ │ │   mov    %rdx,0x70(%rsp)
│ │ │   mov    $0x48,%eax
│ │ │   lea    0x5230d3a(%rip),%rbx
│ │ │   mov    $0x1,%ecx
│ │ │   call   42aae0 <runtime.mallocgcSmallScanNoHeaderSC7>
│ │ │   mov    0x28(%rsp),%rdx
│ │ │ @@ -2998952,15 +2998952,15 @@
│ │ │   movups %xmm15,0x20(%rsi)
│ │ │   movups %xmm15,0x28(%rsi)
│ │ │   lea    0x2475a97(%rip),%rsi
│ │ │   mov    %rsi,0x40(%rsp)
│ │ │   movq   $0x2e,0x48(%rsp)
│ │ │   movq   $0x54,0x50(%rsp)
│ │ │   movl   $0x124,0x58(%rsp)
│ │ │ + movabs $0xee2bbbd4b,%rsi
│ │ │ - movabs $0xee2a53750,%rsi
│ │ │   mov    %rsi,0x68(%rsp)
│ │ │   mov    %rdx,0x70(%rsp)
│ │ │   mov    $0x48,%eax
│ │ │   lea    0x5230b9a(%rip),%rbx
│ │ │   mov    $0x1,%ecx
│ │ │   call   42aae0 <runtime.mallocgcSmallScanNoHeaderSC7>
│ │ │   mov    0x28(%rsp),%rdx
[...]
│ │ │ @@ -4194296,8 +4194296,8 @@
│ │ │   mov    %rbx,0xb8(%rsp)
│ │ │   mov    (%rax),%rcx
│ │ │   mov    0x8(%rax),%rbx
│ │ │   mov    0x10(%rdx),%rsi
│ │ │   mov    %rsi,0x90(%rsp)
│ │ │   mov    0x18(%rdx),%rsi
│ │ │   mov    %rsi,0x98(%rsp)
│ │ │ +[ Too much input for diff (SHA256: f67865284994fd8a097f36cc054274ecc7dd61cb8daa34633c55278f28469b09) ]
│ │ │ -[ Too much input for diff (SHA256: db32347bc6ea563c9a73991095196531583f444ea417b460d22ed4e99624de02) ]
```
### Notify maintainers

@asauzeau @LeSuisse @bddvlpr

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605810
