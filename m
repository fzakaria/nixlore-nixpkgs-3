From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't update nixos to latest nixos-unstable (at least gdm doesn't start)
Date: Wed, 01 Jun 2016 15:20:19 +0000
Message-ID: <15824.c223027136@nixpkgs.nixlore.dev>
In-Reply-To: <15824@nixpkgs.nixlore.dev>
References: <15824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15824#issuecomment-223027136
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman This code that I added to my `configuration.nix` and never tried:

``` nix
{
  fileSystems."/media/cassou/sanyen-damien" =
    { device = "/dev/mapper/sanyen-damien";
      fsType = "ext4";
      options = ["uid=1000"];
    };
}
```

I guess it broke my system because `/dev/mapper/sanyen-damien` belongs to an USB HDD which was not plugged in.
