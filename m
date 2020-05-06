From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VS Code: MS
Date: Wed, 06 May 2020 07:09:57 +0000
Message-ID: <87064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87064
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to use MS Liveshare under VS Code, which is a proprietary thing, and comes with a binary. It's not one of the defined vscode extensions

It needs libstdc++.so:
```
-rwxr--r-- 1 wmertens users 86584 Apr 30 18:17 /home/wmertens/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent
$ ldd -d ~/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent
	linux-vdso.so.1 (0x00007ffd2e5ae000)
	libpthread.so.0 => /nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib/libpthread.so.0 (0x00007f834c1b5000)
	libdl.so.2 => /nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib/libdl.so.2 (0x00007f834c1b0000)
	libstdc++.so.6 => not found
	libm.so.6 => /nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib/libm.so.6 (0x00007f834c070000)
	libgcc_s.so.1 => /nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib/libgcc_s.so.1 (0x00007f834c056000)
	libc.so.6 => /nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib/libc.so.6 (0x00007f834be97000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007f834c1d8000)
undefined symbol: _ZTVN10__cxxabiv116__enum_type_infoE, version CXXABI_1.3	(/home/wmertens/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent)
undefined symbol: _ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE, version GLIBCXX_3.4	(/home/wmertens/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent)
undefined symbol: _ZTTSt18basic_stringstreamIcSt11char_traitsIcESaIcEE, version GLIBCXX_3.4	(/home/wmertens/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent)
undefined symbol: _ZNSt8ios_base4InitD1Ev, version GLIBCXX_3.4	(/home/wmertens/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent)
undefined symbol: _ZNSs4_Rep11_S_terminalE, version GLIBCXX_3.4	(/home/wmertens/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent)
undefined symbol: _ZTTSt13basic_fstreamIcSt11char_traitsIcEE, version GLIBCXX_3.4	(/home/wmertens/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent)
undefined symbol: _ZTVSt15basic_streambufIcSt11char_traitsIcEE, version GLIBCXX_3.4	(/home/wmertens/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent)
undefined symbol: _ZNSs4_Rep20_S_empty_rep_storageE, version GLIBCXX_3.4	(/home/wmertens/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent)
```

So I try providing it:
```
$ LD_LIBRARY_PATH=/nix/store/jy89v2q2zv074mvw91jgqcvkmk7yqx69-gcc-9.3.0-lib/lib ldd -d ~/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent 
	linux-vdso.so.1 (0x00007ffe51f2a000)
	libpthread.so.0 => /nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib/libpthread.so.0 (0x00007fa9e77cd000)
	libdl.so.2 => /nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib/libdl.so.2 (0x00007fa9e77c8000)
	libstdc++.so.6 => /nix/store/jy89v2q2zv074mvw91jgqcvkmk7yqx69-gcc-9.3.0-lib/lib/libstdc++.so.6 (0x00007fa9e75e7000)
	libm.so.6 => /nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib/libm.so.6 (0x00007fa9e74a7000)
	libgcc_s.so.1 => /nix/store/jy89v2q2zv074mvw91jgqcvkmk7yqx69-gcc-9.3.0-lib/lib/libgcc_s.so.1 (0x00007fa9e748d000)
	libc.so.6 => /nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib/libc.so.6 (0x00007fa9e72ce000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007fa9e77f0000)
```

Seems ok! But:
```
$ LD_LIBRARY_PATH=/nix/store/jy89v2q2zv074mvw91jgqcvkmk7yqx69-gcc-9.3.0-lib/lib ~/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent 
bash: /home/wmertens/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent: No such file or directory
```

Strace doesn't help:
```
$ LD_LIBRARY_PATH=/nix/store/jy89v2q2zv074mvw91jgqcvkmk7yqx69-gcc-9.3.0-lib/lib strace -f ~/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent 
execve("/home/wmertens/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.2104/dotnet_modules/vsls-agent", ["/home/wmertens/.vscode/extension"...], 0x7ffc9e63d988 /* 93 vars */) = -1 ENOENT (No such file or directory)
strace: exec: No such file or directory
+++ exited with 1 +++
```

LD_DEBUG also shows nothing, this seems to happen before ld is involved?

**Notify maintainers**
@eadwu @synthetica

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.4, NixOS, 20.09pre221814.10100a97c89 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(wmertens): `"home-manager, nixpkgs-20.09pre224255.e23f5308583"`
 - channels(root): `"nixos-20.09pre223023.fce7562cf46, nixos-hardware, nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/home/wmertens/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87064
