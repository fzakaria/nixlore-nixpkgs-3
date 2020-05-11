From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Mon, 11 May 2020 07:05:42 +0000
Message-ID: <86376.c626513216@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-626513216
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c00w the issue is that this would break our CI as ofborg makes evaluation warnings a hard failure. I fixed jx and ipfs. I don't know how to fix tinygo. Any ideas?

```
warning: unknown setting 'experimental-features'
these derivations will be built:
  /nix/store/j755zhaw2a4rvnjwnl1a0rxv571phnp9-tinygo-0.13.0.drv
building '/nix/store/j755zhaw2a4rvnjwnl1a0rxv571phnp9-tinygo-0.13.0.drv' on 'ssh://nix@martha.r'...
unpacking sources
unpacking source archive /nix/store/nqvsjqddy85qxhyb9r81si6dv8xc47qk-source
source root is source
patching sources
configuring
building
builder/ar.go:13:2: no Go files in /build/source/vendor/github.com/blakesmith/ar
cgo/cgo.go:24:2: no Go files in /build/source/vendor/github.com/google/shlex
builder/objcopy.go:10:2: no Go files in /build/source/vendor/github.com/marcinbor85/gohex
main.go:28:2: no Go files in /build/source/vendor/go.bug.st/serial
cgo/cgo.go:25:2: cannot find package "." in:
        /build/source/vendor/golang.org/x/tools/go/ast/astutil
loader/ssa.go:4:2: cannot find package "." in:
        /build/source/vendor/golang.org/x/tools/go/ssa
compiler/llvmutil/llvm.go:10:8: no Go files in /build/source/vendor/tinygo.org/x/go-llvm
builder for '/nix/store/j755zhaw2a4rvnjwnl1a0rxv571phnp9-tinygo-0.13.0.drv' failed with exit code 1
error: build of '/nix/store/j755zhaw2a4rvnjwnl1a0rxv571phnp9-tinygo-0.13.0.drv' on 'ssh://nix@martha.r' failed: builder for '/nix/store/j755zhaw2a4rvnjwnl1a0rxv571phnp9-tinygo-0.13.0.drv' failed with exit code 1
builder for '/nix/store/j755zhaw2a4rvnjwnl1a0rxv571phnp9-tinygo-0.13.0.drv' failed with exit code 1
error: build of '/nix/store/j755zhaw2a4rvnjwnl1a0rxv571phnp9-tinygo-0.13.0.drv' failed
```

```
diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
index 069ef69dc7e..98866b5724f 100644
--- a/pkgs/development/compilers/tinygo/default.nix
+++ b/pkgs/development/compilers/tinygo/default.nix
@@ -12,12 +12,16 @@ buildGoModule rec {
     sha256 = "0x59j56y704m2hfkg78illgw9f6czrx265x887jfd989lnxphyqa";
   };

-  modSha256 = "0y8n4mcr4jhas29ahvk8k4zbj1iz65fdpsgq61qa8kcsm8m5kqa6";
+  vendorSha256 = "0y8n4mcr4jhas29ahvk8k4zbj1iz65fdpsgq61qa8kcsm8m5kqa6";
   enableParallelBuilding = true;
   subPackages = [ "." ];
   buildInputs = [ llvm clang-unwrapped makeWrapper ];
   propagatedBuildInputs = [ lld avrgcc avrdude openocd gcc-arm-embedded ];

   postInstall = ''
     mkdir -p $out/share/tinygo
     cp -a lib src targets $out/share/tinygo
```
