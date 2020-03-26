From: "ertw" <ertw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Thu, 26 Mar 2020 13:14:56 +0000
Message-ID: <82455.c604424253@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-604424253
X-GitHub-Login: ertw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been continuing to try to get this working, and am still unable to do so. One thing I noticed was that I was on unstable, so I switched back to stable, and then tried `boot.kernelPackages = pkgs.linuxPackages_latest;` again. Still no luck though, and boot never gets past `Starting kernel...`. I've attached a photo of the display output in case that is helpful.

![image](https://user-images.githubusercontent.com/3650623/77650197-de3c2200-6f49-11ea-96b9-436809246d6f.png)

Interestingly it isn't totally hung here- I can press ctrl-alt-delete to reboot, and then select a previous generation and boot into it fine. Is there any way for me to get additional debug output at this point to better understand where it is getting stuck? 

What I've tried so far:
* set `boot.consoleLogLevel = 7;`, and this gives the output seen above.
* run `journalctl -b`, but I only see messages from the current, successfully booted generation, not the previous one that did not boot.
