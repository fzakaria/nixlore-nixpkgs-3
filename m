From: "reanimus" <reanimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: segfault in simpleTpmPk11 during ssh
Date: Sun, 08 Sep 2019 19:11:34 +0000
Message-ID: <68320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68320
X-GitHub-Login: reanimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When attempting to use TPM-bound keys with simpleTpmPk11, a segfault occurs.

**To Reproduce**
1. Have simpleTpmPk11 configured for connections (see https://github.com/ThomasHabets/simple-tpm-pk11)
2. Execute ssh to a host configured with the public key from the TPM

**Expected behavior**
SSH connects and negotiates using the TPM-bound key.

**Screenshots**
```
[animus@Phantom:~]$ gdb --args ssh 10.0.0.130 -vv
GNU gdb (GDB) 8.3
Copyright (C) 2019 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from ssh...
(No debugging symbols found in ssh)
(gdb) run
Starting program: /nix/store/djy4d327xw5wk3l34kzgp0hif6x6wr74-system-path/bin/ssh 10.0.0.130 -vv
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/g88xj01xv7xzdx9dy2zwga0vk56fpfbm-glibc-2.27/lib/libthread_db.so.1".
OpenSSH_7.9p1, OpenSSL 1.1.1c  28 May 2019
debug1: Reading configuration data /home/animus/.ssh/config
debug1: /home/animus/.ssh/config line 1: Applying options for *
debug1: Reading configuration data /etc/ssh/ssh_config
debug1: /etc/ssh/ssh_config line 5: Applying options for *
debug2: resolve_canonicalize: hostname 10.0.0.130 is address
debug2: ssh_connect_direct
debug1: Connecting to 10.0.0.130 [10.0.0.130] port 22.
debug1: Connection established.
warning: File "/nix/store/q2vnbr654204znx19ivblr2vhf134mac-gcc-7.4.0-lib/lib/libstdc++.so.6.0.24-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/q2vnbr654204znx19ivblr2vhf134mac-gcc-7.4.0-lib/lib/libstdc++.so.6.0.24-gdb.py
line to your configuration file "/home/animus/.gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/animus/.gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
debug1: provider /run/current-system/sw/lib/libsimple-tpm-pk11.so: manufacturerID <simple-tpm-pk11 manufacturer> cryptokiVersion 0.1 libraryDescription <simple-tpm-pk11 library> libraryVersion 0.1

Program received signal SIGSEGV, Segmentation fault.
0x00007ffff7aeab20 in main_arena () from /nix/store/g88xj01xv7xzdx9dy2zwga0vk56fpfbm-glibc-2.27/lib/libc.so.6
(gdb) bt
#0  0x00007ffff7aeab20 in main_arena () from /nix/store/g88xj01xv7xzdx9dy2zwga0vk56fpfbm-glibc-2.27/lib/libc.so.6
#1  0x00007ffff7e48e03 in EVP_MD_CTX_reset () from /nix/store/d45738i1wnm9zpdq9vdipnzzwprm3chl-openssl-1.1.1c/lib/libcrypto.so.1.1
#2  0x00007ffff7e491a1 in EVP_DigestInit () from /nix/store/d45738i1wnm9zpdq9vdipnzzwprm3chl-openssl-1.1.1c/lib/libcrypto.so.1.1
#3  0x00007fffefd97228 in Trspi_HashInit () from /nix/store/d76r3mzmvm3pp3fycvxz8gk4fhwj91s3-trousers-0.3.13/lib/libtspi.so.1
#4  0x00007fffefd79b23 in Tspi_Context_LoadKeyByBlob () from /nix/store/d76r3mzmvm3pp3fycvxz8gk4fhwj91s3-trousers-0.3.13/lib/libtspi.so.1
#5  0x00007fffefdc7b34 in stpm::tscall(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::function<unsigned int ()>) () from /run/current-system/sw/lib/libsimple-tpm-pk11.so
#6  0x00007fffefdc7cc9 in stpm::auth_required(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const*, stpm::Key const&) () from /run/current-system/sw/lib/libsimple-tpm-pk11.so
#7  0x00007fffefdbc694 in (anonymous namespace)::C_GetTokenInfo(unsigned long, CK_TOKEN_INFO*)::{lambda()#1}::operator()() const () from /run/current-system/sw/lib/libsimple-tpm-pk11.so
#8  0x00007fffefdbcd73 in (anonymous namespace)::wrap_exceptions(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::function<void ()>) () from /run/current-system/sw/lib/libsimple-tpm-pk11.so
#9  0x00007fffefdbe320 in (anonymous namespace)::C_GetTokenInfo(unsigned long, CK_TOKEN_INFO*) () from /run/current-system/sw/lib/libsimple-tpm-pk11.so
#10 0x00005555555a8ed3 in pkcs11_add_provider ()
#11 0x0000555555562704 in main ()
(gdb) 
```
**Additional context**
Add any other context about the problem here.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69, NixOS, 19.09pre191617.4e60699fa72 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(animus): `""`
 - channels(root): `"nixos-19.09pre191617.4e60699fa72"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: simpleTpmPk11
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68320
