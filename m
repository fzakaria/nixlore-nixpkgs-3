From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Mon, 11 Nov 2019 11:42:27 +0000
Message-ID: <63720.c552410448@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-552410448
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ardumont this seems like your system config's boot section is not properly defined.

You should have something along the lines of

```nix
{
  boot.loader.raspberryPi = {
    enable = true;
    version = 4;
  };
}
```

Also, I think the bootloader assumes the firmware partition is mounted to `/boot`, while the sd image mounts it to `/boot/firmware`.
