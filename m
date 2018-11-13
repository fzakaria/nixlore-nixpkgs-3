From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio1 is crashing since 18.09
Date: Tue, 13 Nov 2018 02:15:52 +0000
Message-ID: <49530.c438104088@nixpkgs.nixlore.dev>
In-Reply-To: <49530@nixpkgs.nixlore.dev>
References: <49530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49530#issuecomment-438104088
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok that was it, here is the overlay I use to fix it
```
self: super:
{
  bitwig-studio1 = super.bitwig-studio1.override{
    libxkbcommon = super.libxkbcommon.overrideAttrs( old: rec {
      name = "libxkbcommon-0.7.2";
      src = super.fetchurl {
        url = "https://xkbcommon.org/download/${name}.tar.xz";
        sha256 = "1n5rv5n210kjnkyrvbh04gfwaa7zrmzy1393p8nyqfw66lkxr918";
      };
    });
  };
}
```

@yegortimoshenko  maybe you have a good idea on how to bring this upstream. I will work on a patch in the next days.
