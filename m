From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing symbol for glxinfo
Date: Mon, 16 Feb 2015 14:38:57 +0000
Message-ID: <6364.c74517187@nixpkgs.nixlore.dev>
In-Reply-To: <6364@nixpkgs.nixlore.dev>
References: <6364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6364#issuecomment-74517187
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardware is a Dell precision M4800, lspci says:

```
00:02.0 VGA compatible controller: Intel Corporation 4th Gen Core Processor Integrated Graphics Controller (rev 06)
01:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Venus XT [Radeon HD 8870M / R9 M270X]
```

By default nixos seems to use the radeon driver (but I wanted to use glxinfo to verify exactly that information), but even if I rmmod it (thus relying on the i915 driver) the error is the same
