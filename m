From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Mon, 23 Jan 2023 19:57:25 +0000
Message-ID: <26722.c1400897954@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-1400897954
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That you @TLATER, I was able to reproduce the setup with /boot unencrypted and / encrypted, at first I was surprised that NixOS was not even asking for a password to boot. For that I had to comment the line
`boot.initrd.luks.devices."luks-xxx".keyfile = "/crypto_keyfile.bin"`.

I was always confused about why different distros had differences in luks unlocking, so thank you helping me understand the difference between grub unlocking and initrd unlocking.

However, even with 
```
boot.initrd.systemd.enable = true;
boot.plymouth.enable = true;
boot.plymouth.theme = "breeze";
environment.systemPackages = with pkgs; [
  plymouth
  breeze-plymouth
];
```
I get a line `Show Plymouth Boot Screen`, and then the text prompt as below:
![VirtualBox_NixOS plymouth_24_01_2023_01_17_55](https://user-images.githubusercontent.com/10415894/214135558-e75b118f-d0dc-4bd4-8335-206564284fc6.png)

I get the same result if I use bgrt theme for plymouth. What am I doing wrong this time?

PS: I get the attached in the logs about plymouth
[plymouth.log](https://github.com/NixOS/nixpkgs/files/10483328/plymouth.log)
