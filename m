From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender's GPU support
Date: Sun, 26 Apr 2015 22:53:02 +0000
Message-ID: <7582.c96443849@nixpkgs.nixlore.dev>
In-Reply-To: <7582@nixpkgs.nixlore.dev>
References: <7582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7582#issuecomment-96443849
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you getting any specific errors or are you simply not able to get cuda support enabled.  I am not quite sure what is happening from your description.

If you are overriding it via `configuration.nix` you can use something like:

``` nix
{ config, pkgs, ... }:
{
  nixpkgs.config.packageOverrides = self : rec {
    blender = self.blender.override {
      cudaSupport = true;
    };
  };
}
```
