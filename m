From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xcode installation instructions don't work
Date: Thu, 28 Apr 2022 13:46:11 +0000
Message-ID: <80616.c1112226202@nixpkgs.nixlore.dev>
In-Reply-To: <80616@nixpkgs.nixlore.dev>
References: <80616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80616#issuecomment-1112226202
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, found how:

1. copy the `requireXcode` function from:   https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/os-specific/darwin/xcode/default.nix#L3

2. define overlay:
```nix
  let fix-xcode-overlay = self: super: {
    # hash had to be fixed
    # compute with: nix-hash --type sha256 --type sha256 --base32 Xcode.app
    darwin.xcode_12_3 = requireXcode "12.3" "0kwf1y4llysf1p0nsbqyzccn7d77my0ldagr5fi3by4k0xy3d189";
  };
```
3. now you can use this when importing `nixpkgs`:
```nix
import <nixpkgs> {
    config.allowUnfree = true;
    overlays = [ fix-xcode-overlay ];
    ...
  }
```
