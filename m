From: "mtwie" <mtwie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beep: can not open device
Date: Wed, 20 Mar 2024 16:07:21 +0000
Message-ID: <31112.c2009943909@nixpkgs.nixlore.dev>
In-Reply-To: <31112@nixpkgs.nixlore.dev>
References: <31112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31112#issuecomment-2009943909
X-GitHub-Login: mtwie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue with ubuntu.conf preventing me from loading the pcspkr module.
This overlay takes care of it by commenting out the offending line:
```
nixpkgs.overlays = [(
  self: super: {
    kmod-blacklist-ubuntu = super.kmod-blacklist-ubuntu.overrideAttrs (old: {
      fixupPhase = ''
        substituteInPlace "$out"/modprobe.conf \
        --replace "blacklist pcspkr" "#blacklist pcspkr"
      '';
    });
  }
)];
```
