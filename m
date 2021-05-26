From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Wed, 26 May 2021 23:12:31 +0000
Message-ID: <82455.c849179516@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-849179516
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly new to NixOS, so sorry if my `+1` doesn't have all of the important details, but my previously working Raspberry Pi 3 on NixOS now won't get past `Starting kernel ...`, and this seems to be the top relevant Google result ¯\\_(ツ)_/¯

I can get it to boot if I use the boot menu to go back a few iterations (config number 4 works, from sometime in May 2020).

The working kernel is `5.6.14`.

I don't think the others are suffering from just an HDMI issue, since SSH never comes up either, though I'm sure I could be wrong.

I'm not sure if this has helpful info on the non-booting versions or not:

```console
$ ls -lh /boot/nixos/
total 137M
-r--r--r--  1 root root 7.4M May 23  2020 54i0xpp1s0llkd9q9srfsfvc74jfv5mv-initrd-linux-5.4.42-initrd
-r--r--r--  1 root root 7.4M May 23  2020 bs488cw4q794za7hmzds5dxnm5n1814r-initrd-linux-5.6.14-initrd
-r--r--r--  1 root root 7.8M May 21  2020 cj229kfgx5gvsj04ywfnvyd4k7cm2m61-initrd-linux-5.4.42-initrd
dr-xr-xr-x 28 root root 4.0K May 21  2020 j2lsn0dw9ag254cdzswd8aqqk2z7g5ga-linux-5.4.42-dtbs
-r--r--r--  1 root root  35M May 21  2020 j2lsn0dw9ag254cdzswd8aqqk2z7g5ga-linux-5.4.42-Image
dr-xr-xr-x 29 root root 4.0K May 23 09:17 jdpxscl5rx8nzhs2v0m61mngangljsbv-linux-5.7.19-dtbs
-r--r--r--  1 root root  38M May 23 09:16 jdpxscl5rx8nzhs2v0m61mngangljsbv-linux-5.7.19-Image
dr-xr-xr-x 29 root root 4.0K May 23  2020 k3w7xwqmyxykpn5cib0xfr1883mgma54-linux-5.6.14-dtbs
-r--r--r--  1 root root  36M May 23  2020 k3w7xwqmyxykpn5cib0xfr1883mgma54-linux-5.6.14-Image
-r--r--r--  1 root root 7.4M May 23 09:16 zc186l88irywwnzp6a0nwbs7yngb1nr0-initrd-linux-5.7.19-initrd
```

I hope this is helpful!
