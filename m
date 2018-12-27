From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zramSwap: allow configure compression algorithm + cleanups
Date: Thu, 27 Dec 2018 23:24:14 +0000
Message-ID: <52991.c450251776@nixpkgs.nixlore.dev>
In-Reply-To: <52991@nixpkgs.nixlore.dev>
References: <52991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52991#issuecomment-450251776
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using zstd compression, but current module doesn't allow to change compressor declaratively.

I came across this also, and what I was doing for a while was that I added an `algorithm` option but  used an additional `udev` rule to implement it
```
services.udev.extraRules = ''
  KERNEL=="zram[0-9]*", ENV{SYSTEMD_WANTS}="zram-init-%k.service", TAG+="systemd", ATTR{comp_algorithm}="${cfg.algorithm}"
'';
```

I also think there's a `disksize` attribute as well.
