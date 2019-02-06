From: "ivan-m" <ivan-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Black screen with amdgpu
Date: Wed, 06 Feb 2019 15:14:26 +0000
Message-ID: <54050.c461059229@nixpkgs.nixlore.dev>
In-Reply-To: <54050@nixpkgs.nixlore.dev>
References: <54050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54050#issuecomment-461059229
X-GitHub-Login: ivan-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@clhodapp thank you so much for figuring this out!

For the record, my implementation of this is:
```nix
let
  unstable = (import <unstable> {
    config = {allowUnfree = true;};
  });
in
{
  nixpkgs.config = {
    packageOverrides = super: let self = super.pkgs; in {
      linuxPackages_latest = unstable.linuxPackages_latest;
    };
  };
}
```
And then using `boot.kernelPackages = pkgs.linuxPackages_latest;`.

I too would appreciate 4.20 being brought into 18.09.
