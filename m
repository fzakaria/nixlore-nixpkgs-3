From: "bsmt" <bsmt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM 3.8 fails to build on OS X 10.11
Date: Sun, 10 Apr 2016 23:34:49 +0000
Message-ID: <14542.c208092429@nixpkgs.nixlore.dev>
In-Reply-To: <14542@nixpkgs.nixlore.dev>
References: <14542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14542#issuecomment-208092429
X-GitHub-Login: bsmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, after fixing the hash issue, both libcxx and libc++abi needed to be changed, I ran into another issue. When building sanitizer_mac.cc in compiler-rt, the compiler spits something like this out:

```
/private/var/folders/gn/bmrb7z1x36x57qvfl77myt140000gn/T/nix-build-llvm-3.8.0.drv-0/llvm/projects/co
mpiler-rt/lib/sanitizer_common/sanitizer_mac.cc:446:55: error: too few arguments provided to functio
n-like macro invocation
        os_trace("Address Sanitizer reported a failure.");

/nix/store/5rcaaig3p888kagqx66l0mran7f2j88r-Libsystem-osx-10.9.5/include/os/trace.h:46:9: note: macro 'os_trace' defined here
#define os_trace(tag, fmt, ...) __extension__({\

/private/var/folders/gn/bmrb7z1x36x57qvfl77myt140000gn/T/nix-build-llvm-3.8.0.drv-0/llvm/projects/co
mpiler-rt/lib/sanitizer_common/sanitizer_mac.cc:446:7: error: use of undeclared identifier 'os_trace
'; did you mean '_os_trace'?
      os_trace("Address Sanitizer reported a failure.");
      ^~~~~~~~
      _os_trace
/nix/store/5rcaaig3p888kagqx66l0mran7f2j88r-Libsystem-osx-10.9.5/include/os/trace.h:35:1: note: '_os
_trace' declared here                                                                              
_os_trace(const char *msg, ...);
```

Since the 3.8 nix expressions were basically copy-pasted from 3.7, as shown by the hash error, and llvm 3.7 evidently built fine for OS X, this is strange. I'll try building everything outside of nix and see what happens.
