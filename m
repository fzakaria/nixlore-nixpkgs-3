From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "ghidra: use autoPatchelfHook"
Date: Sun, 17 Mar 2019 17:09:19 +0000
Message-ID: <57811.c473685333@nixpkgs.nixlore.dev>
In-Reply-To: <57811@nixpkgs.nixlore.dev>
References: <57811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57811#issuecomment-473685333
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, maybe hold on a bit here. There's something weird going on.

The version currently cached on cache.nixos.org seems broken, but building the package from head seems fine:

```
$ nix-build --check -I nixpkgs=/home/delroth/work/nixpkgs -A ghidra-bin
...
error: derivation '/nix/store/mi9a4b95rxhjsh3byf9gzi7jfjxknn4x-ghidra-9.0.drv' may not be deterministic: output '/nix/store/c9wx72a373syghznsj5w2vkm6v66kcwf-ghidra-9.0' differs from '/nix/store/c9wx72a373syghznsj5w2vkm6v66kcwf-ghidra-9.0.check'

$ readelf -a /nix/store/c9wx72a373syghznsj5w2vkm6v66kcwf-ghidra-9.0/lib/ghidra/Ghidra/Features/Decompiler/os/linux64/decompile | grep -i interpreter
      [Requesting program interpreter: /lib64/ld-linux-x86-64.so.2]

$ readelf -a /nix/store/c9wx72a373syghznsj5w2vkm6v66kcwf-ghidra-9.0.check/lib/ghidra/Ghidra/Features/Decompiler/os/linux64/decompile | grep -i interpreter
      [Requesting program interpreter: /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/ld-linux-x86-64.so.2]
```

Not sure what happened there.
