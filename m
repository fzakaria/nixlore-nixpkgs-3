From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghidra: "Problem launching decompiler"
Date: Sat, 16 Mar 2019 21:59:29 +0000
Message-ID: <57769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57769
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When analyzing a binary, ghidra repeatedly pops "Problem launching decompiler" error messages, due to the following issue:

```
java.io.IOException: Cannot run program "/nix/store/c9wx72a373syghznsj5w2vkm6v66kcwf-ghidra-9.0/lib/ghidra/Ghidra/Features/Decompiler/os/linux64/decompile": error=2, No such file or directory
```

Seems like a packaging issue of some sort with the decompiler. It's distributed as an ELF blob and likely needs some interpreter path patching.

### Steps to reproduce

Try using ghidra.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.1-hardened, NixOS, 19.09.git.53bbb34 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(delroth): `""`
 - nixpkgs: `/home/delroth/work/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57769
