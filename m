From: "makoConstruct" <makoConstruct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound doesn't work properly: subwoofer not recognized
Date: Sun, 20 Aug 2023 00:38:19 +0000
Message-ID: <51037.c1685141199@nixpkgs.nixlore.dev>
In-Reply-To: <51037@nixpkgs.nixlore.dev>
References: <51037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51037#issuecomment-1685141199
X-GitHub-Login: makoConstruct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should mention that the sound situation is even worse today, for whatever reason, you don't even get the tinny sound until you
```nix
boot.extraModprobeConfig = "options snd_intel_dspcfg dsp_driver=1";
```
Improvements to the hardware-configuration.nix generator could probably be made.
More discussion here https://discourse.nixos.org/t/sound-not-working/12585/4
