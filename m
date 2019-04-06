From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-7.0.1 fails tests on armv7
Date: Sat, 06 Apr 2019 04:34:41 +0000
Message-ID: <57472.c480473451@nixpkgs.nixlore.dev>
In-Reply-To: <57472@nixpkgs.nixlore.dev>
References: <57472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57472#issuecomment-480473451
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're in the situation I was in, and are unable to rebuild your ARMv7 system because it has inexplicably decided it needs llvm 7.0.1 as part of that build when it didn't used to, you can add something along the lines of the following to your configuration.nix:

```
nixpkgs.overlays = [
  (self: super: {
    mesa_noglu = super.mesa_noglu.override {
      llvmPackages = self.llvmPackages_6;
    };
  })
];
```

You will have to adapt it for whichever package is pulling in the unbuildable LLVM, which you can discover by looking at the list of unbuildable packages that nixos-rebuild spits out at the end and finding the one immediately after LLVM. You can verify that it's the right one by checking all-packages.nix in the repo and seeing that its callPackage parameters specify llvmPackages_7.
