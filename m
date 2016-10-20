From: "NotBrianZach" <NotBrianZach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack_1_2_0 fails to build on OSX
Date: Thu, 20 Oct 2016 06:12:55 +0000
Message-ID: <18942.c255018059@nixpkgs.nixlore.dev>
In-Reply-To: <18942@nixpkgs.nixlore.dev>
References: <18942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18942#issuecomment-255018059
X-GitHub-Login: NotBrianZach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on nixos, and stack also fails to build for me (says there's a patch but doesn't actually give me the option to apply it)

```
[zach@nixos:~/dotfiles]$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable

[zach@nixos:~/dotfiles]$ nixos-version
16.09.663.3dc0897 (Flounder)

[zach@nixos:~/dotfiles]$ nix-env -i stack
warning: there are multiple derivations named ‘stack-1.2.0’; using the first one
installing ‘stack-1.2.0’
these derivations will be built:
  /nix/store/4wpcdqf6r6ipiapms4n3ci16m0af3w9d-stack-1.2.0.drv
building path(s) ‘/nix/store/l1qhaq97gsz135j4qx600cif4ixk33wq-stack-1.2.0’
setupCompilerEnvironmentPhase
Build with /nix/store/r6n3qv0cyjsz8pcb4xdllssddgbk6s88-ghc-8.0.1.
unpacking sources
unpacking source archive /nix/store/cgzmpfhlh2mrlypzsmzv6ha9xwbmfh59-stack-1.2.0.tar.gz
source root is stack-1.2.0
setting SOURCE_DATE_EPOCH to timestamp 1473985085 of file stack-1.2.0/stack.cabal
patching sources
applying patch /nix/store/23b89m9jr23yk8d30w2n6g5xida7hx39-7f7f1a5f67f4ecdd1f3009495f1ff101dd38047e.patch
patching file src/Stack/Ghci.hs
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/Stack/Ghci.hs.rej
builder for ‘/nix/store/4wpcdqf6r6ipiapms4n3ci16m0af3w9d-stack-1.2.0.drv’ failed with exit code 1
error: build of ‘/nix/store/4wpcdqf6r6ipiapms4n3ci16m0af3w9d-stack-1.2.0.drv’ failed
```
