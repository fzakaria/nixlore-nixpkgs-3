From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LLVM package missing targets which are supposed to be enabled by default
Date: Thu, 07 Feb 2019 16:30:08 +0000
Message-ID: <55397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55397
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#52031 broke the LLVM package. Previously all the LLVM default targets were built, now we have only these targets built (on my machine):

```
    amdgcn - AMD GCN GPUs
    r600   - AMD GPUs HD2XXX-HD6XXX
    wasm32 - WebAssembly 32-bit
    wasm64 - WebAssembly 64-bit
    x86    - 32-bit X86: Pentium-Pro and above
    x86-64 - 64-bit X86: EM64T and AMD64
```

LLVM is a general purpose library for compiler frontends, you can't just delete target backends from it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55397
