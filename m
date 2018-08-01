From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package duplicate dependencies and overriding nixpkgs pkgs
Date: Wed, 01 Aug 2018 02:11:55 +0000
Message-ID: <44255.c409425953@nixpkgs.nixlore.dev>
In-Reply-To: <44255@nixpkgs.nixlore.dev>
References: <44255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44255#issuecomment-409425953
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh thanks for the response.

I did find that PR.

Just regarding you saying there is an almost better way to do it, are you referring to:

```nix
{
  pkgs ? import ./pkgs.nix
}:
  let
    pkgs_ = pkgs // {
      config = pkgs.config // {
        packageOverrides = pkgs: {
          python36 = pkgs.python36.override {
            packageOverrides = self: super: {
              matplotlib = super.matplotlib.override { enableQt = true; };
            };
          };
        };
      };
    };
  in
    with pkgs_;
```

Because I find that my `default.nix` takes a `pkgs` instead of the `nixpkgs` function, and I wanted to override the `pkgs` without having to reapply the `nixpkgs` function.
