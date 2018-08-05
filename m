From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use LLVM 6 with llvm-hs, don't run tests on Darwin.
Date: Sun, 05 Aug 2018 13:52:26 +0000
Message-ID: <44468.c410521640@nixpkgs.nixlore.dev>
In-Reply-To: <44468@nixpkgs.nixlore.dev>
References: <44468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44468#issuecomment-410521640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44468&attempt_id=e3ac6024-d006-40f0-b325-7aa63ead48f7)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.llvm-hs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
