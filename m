From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: Move cudatoolkit to nativeBuildInputs
Date: Sat, 06 Jul 2019 23:48:03 +0000
Message-ID: <60002.c508960786@nixpkgs.nixlore.dev>
In-Reply-To: <60002@nixpkgs.nixlore.dev>
References: <60002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60002#issuecomment-508960786
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mtn @fkstef I just ran into this problem and spent a long time trying to solve it.  The answer is actually quite simple.  This fix has not been backported to 19.03.  You can either pin to this fix using pinning or use an overrideAttr directive.  I did the second, but the first might be more useful if you're planning on a long term thing.

For instance, here is an example shell.nix
```
let
  pkgs = import <nixpkgs> {};
  pytorch-cuda = pkgs.python37Packages.pytorchWithCuda.overrideAttrs (oldAttrs: {
    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.cudatoolkit ];
  });
  python3 = pkgs.python3.withPackages (ps: with ps; [opencv4 numpy pytorch-cuda]);

in pkgs.stdenv.mkDerivation (with pkgs; {
  name = "env";

  buildInputs = [
    python3
  ];

})
```
