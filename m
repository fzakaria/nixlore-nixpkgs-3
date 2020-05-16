From: "hexop" <hexop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No input devices available
Date: Sat, 16 May 2020 02:56:20 +0000
Message-ID: <80960.c629578314@nixpkgs.nixlore.dev>
In-Reply-To: <80960@nixpkgs.nixlore.dev>
References: <80960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80960#issuecomment-629578314
X-GitHub-Login: hexop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hexop Can you share your configuration? Do you also have a working microphone?
> 
> For me, sound output started working simply by using the latest kernel

Sure thing, I don't know what could be relevant so I'll just [link](https://coolneng.duckdns.org/gitea/coolneng/panacea) my git repo.
I tested my microphone with `arecord`, it wouldn't work before that, I tested on Skype and it works perfectly!

> @hexop thanks for the suggestion.
> 
> I have the following now:
> 
> ```
> boot.kernelPackages = pkgs.linuxPackagesFor pkgs.linux_latest;
> hardware.firmware = [ pkgs.alsa-firmware ];
> ```
> 
> Still no mic, though disappointed

Sorry to hear that, I don't know if it makes a difference but I have:

`boot.kernelPackages = pkgs.linuxPackages_latest;
environment.systemPackages = with pkgs; [ alsa-firmware] ;`

After installing it, all I had to do was run `alsamixer -c 0` and unmute Capture.
Maybe you can find something relevant in my repo linked above.
