From: "Isomorph70" <Isomorph70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beep: can not open device
Date: Tue, 23 May 2023 21:36:17 +0000
Message-ID: <31112.c1560153023@nixpkgs.nixlore.dev>
In-Reply-To: <31112@nixpkgs.nixlore.dev>
References: <31112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31112#issuecomment-1560153023
X-GitHub-Login: Isomorph70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to get beep to work. I am new on NixOs, so I tried to replicate my other developer computer and that includes the beep command.

I figured out, that if I manually modprobe the pcspkr kernel module then beep works.

I tried to add pcspkr to the NixOs configuration, but it didn't work, so I started to investigate the problem.

I found that the module is blocked in /etc/modprobe.d/ubuntu.conf.

```shell
# ugly and loud noise, getting on everyone's nerves; this should be done by a
# nice pulseaudio bing (Ubuntu: #77010)
blacklist pcspkr
``` 

Some .conf files from other distributions seems to be linked in modprobe.d, this break the 
intention that things can be setup from the the NixOs configuration file.
