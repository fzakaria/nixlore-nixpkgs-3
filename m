From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome3: add sound-theme-freedesktop
Date: Sun, 03 Nov 2019 16:19:42 +0000
Message-ID: <71416.c549153689@nixpkgs.nixlore.dev>
In-Reply-To: <71416@nixpkgs.nixlore.dev>
References: <71416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71416#issuecomment-549153689
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can also abuse `QEMU_NET_OPTS` environment variable:
> 
> ```
> $ env QEMU_NET_OPTS="hostfwd=tcp::2222-:22,hostfwd=tcp::8888-:80 -soundhw help" ./result/bin/run-*-vm
> Valid sound card names (comma separated):
> sb16        Creative Sound Blaster 16
> es1370      ENSONIQ AudioPCI ES1370
> ac97        Intel 82801AA AC97 Audio
> adlib       Yamaha YM3812 (OPL2)
> gus         Gravis Ultrasound GF1
> cs4231a     CS4231A
> hda         Intel HD Audio
> pcspk       PC speaker
> 
> -soundhw all will enable all of the above
> ```

Thanks, I was able to test with nixos option :+1: 
(happened to also have intel audio)
