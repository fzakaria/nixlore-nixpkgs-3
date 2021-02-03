From: "aduong" <aduong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Wed, 03 Feb 2021 05:07:38 +0000
Message-ID: <24386.c772232891@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-772232891
X-GitHub-Login: aduong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those looking for a solution in 2021 (this is one of the first results searching for similar terms), a key file can be included in the initrd using [`boot.initrd.secrets`](https://nixos.org/manual/nixos/stable/options.html#opt-boot.initrd.secrets). This might look something like

```nix
{
  boot.initrd.luks.devices.root = {
    device = "...";
    preLVM = true;
    allowDiscards = true;
    keyFile = "/crypto_keyfile.bin";
  };


  boot.initrd.secrets = {
    "/crypto_keyfile.bin" = "/boot/initrd/crypto_keyfile.bin";
  };
}
```

And, while writing this comment, I found [this gist](https://gist.github.com/ladinu/bfebdd90a5afd45dec811296016b2a3f) which basically does the same thing.
