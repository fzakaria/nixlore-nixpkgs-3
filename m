From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithHoogle broken in master
Date: Sun, 08 Jun 2025 03:38:41 +0000
Message-ID: <27953.c2953491867@nixpkgs.nixlore.dev>
In-Reply-To: <27953@nixpkgs.nixlore.dev>
References: <27953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27953#issuecomment-2953491867
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know when this gets fixed but,

```nix
{
  description = "A very basic flake";

  outputs = { self, nixpkgs }: {

    devShells.x86_64-linux.default =
      let
        pkgs = import nixpkgs { system = "x86_64-linux"; };
        ghcenv = pkgs.haskell.packages.ghc98.ghcWithHoogle (hp: with hp; [
          aeson
        ]);
      in
      pkgs.mkShell {
        buildInputs = [
          ghcenv
        ];
      };

  };
}
```

```console
[alice@applePrincess:/tmp/y]$ nix flake metadata
Resolved URL:  path:/tmp/y
Locked URL:    path:/tmp/y?lastModified=1749353709&narHash=sha256-HXVJjBMPO7kZSyhMENSKBEGMPTVKZQDVQ4wfZPhSfGI%3D
Description:   A very basic flake
Path:          /nix/store/r26gi9mhdsj5szsvka4zpar49b8r3xkv-source
Last modified: 2025-06-08 03:35:09
Inputs:
└───nixpkgs: github:NixOS/nixpkgs/a4ff0e3c64846abea89662bfbacf037ef4b34207?narHash=sha256-UAaWOyQhdp7nXzsbmLVC67fo%2BQetzoTm9hsPf9X3yr4%3D (2025-06-06 12:35:49)
```

I can search aeson info:
![Image](https://github.com/user-attachments/assets/6a0c7887-f7c8-4c7e-a955-04aa9bb72d2b)

So I close this.
