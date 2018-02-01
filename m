From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Thu, 01 Feb 2018 04:02:10 +0000
Message-ID: <34351.c362151845@nixpkgs.nixlore.dev>
In-Reply-To: <34351@nixpkgs.nixlore.dev>
References: <34351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351#issuecomment-362151845
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nox-review failed with
```
             ^~~~~~~~~~~~~~~~~
/tmp/nix-build-VirtualBox-GuestAdditions-5.2.4-4.15.drv-0/install/src/vboxguest-5.2.4/vboxguest/r0drv/linux/timer-r0drv-linux.c:1592:52: error: 'struct timer_list' has no member named 'data'
```
but I don't think this is due to my patch. I ran with success for instance:
`nix-build -A linuxPackages_4_9.virtualboxGuestAdditions  ~/nixpkgs --show-trace`

I have rebased and pushed. I think it's ready.
