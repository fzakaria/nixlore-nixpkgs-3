From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird graphical glitches
Date: Wed, 29 Apr 2020 16:40:52 +0000
Message-ID: <86212.c621328430@nixpkgs.nixlore.dev>
In-Reply-To: <86212@nixpkgs.nixlore.dev>
References: <86212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86212#issuecomment-621328430
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@M-Gregoire Taking the expression from older revision of nixpkgs should work. You will need to adjust the hashes and maybe the attributes passed to match the line in `pkgs/top-level/all-packages.nix` of the nixpkgs revision you chose:

```nix
(with pkgs; let
  oldNixpkgs = fetchzip {
    name = "old-nixpkgs";
    url = "https://github.com/NixOS/nixpkgs/archive/9073a0cb8b2f419785a60969e11e96733f29b200.tar.gz";
    hash = "sha256-0C94cOmB7dxpWzSXlLNt2OyhEt20qX9murBWUh52HLo=";
  };
in callPackage "${oldNixpkgs}/pkgs/development/libraries/mesa/default.nix" {
  llvmPackages = llvmPackages_9;
  inherit (darwin.apple_sdk.frameworks) OpenGL;
  inherit (darwin.apple_sdk.libs) Xplugin;
})
```
