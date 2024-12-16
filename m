From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swapDevices.*.encrypted doesn't work
Date: Mon, 16 Dec 2024 01:05:21 +0000
Message-ID: <66406.c2544265388@nixpkgs.nixlore.dev>
In-Reply-To: <66406@nixpkgs.nixlore.dev>
References: <66406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66406#issuecomment-2544265388
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to share my setup. For some reason the `ecrypted` option just does not work for me, it does not even get decrypted and no swap is mounted. However, I realised I could just do this: 
```nix
  swapDevices = [
    { device = "/dev/mapper/swap"; }
  ];

  boot.initrd.luks.reusePassphrases = true;
  boot.initrd.luks.devices = {
    "swap".device = "/dev/disk/by-partlabel/cryptswap";
  };
```
I encrypted the `cryptswap` partition with the same password I used for my `cryptroot` partition, so that the password can be reused. And this just works. Swap gets decrypted, mountend and hibernation works too!
