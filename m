From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD Radeon RX 5700XT "(EE) No devices detected"
Date: Mon, 16 Mar 2020 20:39:51 +0000
Message-ID: <80815.c599748239@nixpkgs.nixlore.dev>
In-Reply-To: <80815@nixpkgs.nixlore.dev>
References: <80815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80815#issuecomment-599748239
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on `nixos-20.03` commit `da92e0566d1381184faae4f2c2a69f5ba2a2a08d`.
```
Linux old-phoenix 5.5.8 #1-NixOS SMP Thu Mar 5 15:45:26 UTC 2020 x86_64 GNU/Linux
```

And use the following config for my 5700 XT:
```nix
{
  services.xserver = {
    videoDrivers = [ "amdgpu" ];
    # https://wiki.parabola.nu/ATI
    deviceSection = ''
      Option "TearFree" "true"
    '';
  };
}
```

I am actually running it on a 10 year old motherboard which should not be able to run it, since the card requires UEFI. Luckily it has this Express Asus Gate feature that is somewhat like UEFI, which can fool the GPU to work properly.
