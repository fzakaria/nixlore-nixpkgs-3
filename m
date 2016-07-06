From: "zmthy" <zmthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-16.03 under virtualbox: xorg: no screens found
Date: Wed, 06 Jul 2016 05:34:52 +0000
Message-ID: <16641.c230675077@nixpkgs.nixlore.dev>
In-Reply-To: <16641@nixpkgs.nixlore.dev>
References: <16641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16641#issuecomment-230675077
X-GitHub-Login: zmthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `virtualisation.virtualbox.guest.enable` needs to be set to `true` if the VM uses UEFI to boot, otherwise you get a different crash when launching X:

```
(II) VESA(0): initializing int10
(EE) VESA(0): V_BIOS address 0x0 out of range
...
(EE) Screen(s) found, but none have a usuable configuration.
(EE)
Fatal server error:
(EE) no screens found(EE)
(EE)
```

There are references to this problem for other operating systems around the web.

My experience was that setting it to `false` allowed it to launch correctly on the first reboot, and then it consistently crashed every boot after that.
