From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nVidia prime results in missing symbols
Date: Sat, 16 May 2020 02:38:20 +0000
Message-ID: <87859.c629576523@nixpkgs.nixlore.dev>
In-Reply-To: <87859@nixpkgs.nixlore.dev>
References: <87859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87859#issuecomment-629576523
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. `xrandr --listproviders` displays only modesetting:

```
Providers: number : 1
Provider 0: id: 0x43 cap: 0xf, Source Output, Sink Output, Source Offload, Sink Offload crtcs: 3 outputs: 1 associated providers: 0 name:modesetting
```

The setup
```
  services.xserver.videoDrivers = [ "nvidia" "modesetting" ];
  hardware.nvidia.modesetting.enable = true;
  hardware.nvidia.optimus_prime.enable = true;
  hardware.nvidia.optimus_prime.nvidiaBusId = "PCI:01:00:0";
  hardware.nvidia.optimus_prime.intelBusId = "PCI:00:02:0";
```

Interesting from logs it looks like Xorg sees both cards.
