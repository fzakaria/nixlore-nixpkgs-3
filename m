From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pythonPackages.pwntools` needs cross-compiled version of `binutils`
Date: Sat, 16 May 2020 20:32:58 +0000
Message-ID: <87978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87978
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When wanting to write shellcodes for foreign architectures, `pwntools` complains about the absence of a cross-compiled `binutils`.

**To Reproduce**
```
$ nix-shell -p "python3.withPackages (p: with p; [ pwntools ])" --run python
>>> from pwn import *; shellcode = asm(['mov rax, rbx'], arch='aarch64')
```
Gives the following error: `[ERROR] Could not find 'as' installed for ContextType(arch = 'aarch64', bits = 64, endian = 'little')`

see full error
```
[ERROR] Could not find 'as' installed for ContextType(arch = 'aarch64', bits = 64, endian = 'little')
    Try installing binutils for this architecture:
    https://docs.pwntools.com/en/stable/install/binutils.html
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/home/pamplemousse/Workspace/ctf/defcon/venv/lib/python2.7/site-packages/pwnlib/context/__init__.py", line 1395, in setter
    return function(*a, **kw)
  File "/home/pamplemousse/Workspace/ctf/defcon/venv/lib/python2.7/site-packages/pwnlib/asm.py", line 646, in asm
    assembler = _assembler()
  File "/home/pamplemousse/Workspace/ctf/defcon/venv/lib/python2.7/site-packages/pwnlib/asm.py", line 212, in _assembler
    gas = which_binutils('as')
  File "/home/pamplemousse/Workspace/ctf/defcon/venv/lib/python2.7/site-packages/pwnlib/context/__init__.py", line 1392, in setter
    return function(*a)
  File "/home/pamplemousse/Workspace/ctf/defcon/venv/lib/python2.7/site-packages/pwnlib/asm.py", line 207, in which_binutils
    print_binutils_instructions(util, context)
  File "/home/pamplemousse/Workspace/ctf/defcon/venv/lib/python2.7/site-packages/pwnlib/asm.py", line 138, in print_binutils_instructions
    """.strip() % locals())
  File "/home/pamplemousse/Workspace/ctf/defcon/venv/lib/python2.7/site-packages/pwnlib/log.py", line 417, in error
    raise PwnlibException(message % args)
pwnlib.exception.PwnlibException: Could not find 'as' installed for ContextType(arch = 'aarch64', bits = 64, endian = 'little')
Try installing binutils for this architecture:
https://docs.pwntools.com/en/stable/install/binutils.html
```
**Notify maintainers**

@bennofs , @kristoff3r

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"                                                                         ~/Workspace/ctf
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/9c9mjrmfdschylny0bhkxxd7y0m90piw-nix-info
copying path '/nix/store/9c9mjrmfdschylny0bhkxxd7y0m90piw-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.09pre222244.22a3bf9fb9e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(pamplemousse): `"nixos-hardware"`
 - channels(root): `"nixos-20.09pre222244.22a3bf9fb9e, nixos-hardware"`
 - nixpkgs: `/home/pamplemousse/Workspace/tools/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87978
