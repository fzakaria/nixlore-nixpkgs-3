From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Sun, 16 Feb 2020 11:41:14 +0000
Message-ID: <78482.c586696430@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-586696430
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieGoldeneEnte, I don't see what you are at. I did
```
$ find /nix/store/p40b1xr5amm162hgy3l180i01i5plni9-llvm-10.0.0rc2 -name "libLLVM-*"

[nix-shell:~/nixpkgs]$ find /nix/store/p40b1xr5amm162hgy3l180i01i5plni9-llvm-10.0.0rc2 -name "libLLVM*"
/nix/store/p40b1xr5amm162hgy3l180i01i5plni9-llvm-10.0.0rc2/lib/libLLVMCFGuard.a
/nix/store/p40b1xr5amm162hgy3l180i01i5plni9-llvm-10.0.0rc2/lib/libLLVMOrcError.a
/nix/store/p40b1xr5amm162hgy3l180i01i5plni9-llvm-10.0.0rc2/lib/libLLVMMipsInfo.a
/nix/store/p40b1xr5amm162hgy3l180i01i5plni9-llvm-10.0.0rc2/lib/libLLVMGlobalISel.a
/nix/store/p40b1xr5amm162hgy3l180i01i5plni9-llvm-10.0.0rc2/lib/libLLVMAnalysis.a
<snip>

$ find /nix/store/p40b1xr5amm162hgy3l180i01i5plni9-llvm-10.0.0rc2 -name "*dylib"
/nix/store/p40b1xr5amm162hgy3l180i01i5plni9-llvm-10.0.0rc2/lib/libRemarks.dylib
/nix/store/p40b1xr5amm162hgy3l180i01i5plni9-llvm-10.0.0rc2/lib/libLTO.dylib
```
There is no `libLLVM-*.dylib` around.
