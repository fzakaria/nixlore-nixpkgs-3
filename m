From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long startup and shutdown on 20.03 BETA
Date: Sun, 23 Feb 2020 23:34:50 +0000
Message-ID: <80871.c590130098@nixpkgs.nixlore.dev>
In-Reply-To: <80871@nixpkgs.nixlore.dev>
References: <80871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80871#issuecomment-590130098
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dayflip one of the changes with 20.03 is the default kernel changed from 4.19 (previous LTS) to 5.5 (current LTS).

As far as "slow boot" is concerned, If there is a kernel-side regression that is causing issues on your hardware, switching to 4.19 would help figuring out where the issue may lie.

```
boot.kernelPackages = pkgs.linuxPackages_4_19;
```

That is, assuming you weren't already using Linux 5.5 on NixOS 19.09.
