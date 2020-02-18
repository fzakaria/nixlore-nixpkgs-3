From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Tue, 18 Feb 2020 15:26:03 +0000
Message-ID: <79877.c587517053@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-587517053
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source location doesn't seem to be a problem anymore.
```
nix-repl> simplisticCallPackage = file: makeOverridable (import file) pkgs     

nix-repl> simplisticCallPackage ./foo.nix
error: anonymous function at /home/user/h/nixpkgs/foo.nix:1:1 called without required argument 'qux', at /home/user/h/nixpkgs/lib/customisation.nix:69:16
```

which is at least as good as the current

```
nix-repl> callPackage ./foo.nix {}
error: anonymous function at /home/user/h/nixpkgs/foo.nix:1:1 called without required argument 'qux', at /home/user/h/nixpkgs/lib/customisation.nix:69:16
```

Prior has all information necessary for Nix to give an improved error message, because `makeOverridable` passes all arguments. It does not use `intersectAttrs` and as shown in the output, which is without `--show-trace`, source location is available. Did I miss something?
