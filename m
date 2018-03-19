From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5.systemsettings can't load: kcm_splashscreen, kcm_desktoptheme, kcm_lookandfeel
Date: Mon, 19 Mar 2018 10:03:05 +0000
Message-ID: <27050.c374159479@nixpkgs.nixlore.dev>
In-Reply-To: <27050@nixpkgs.nixlore.dev>
References: <27050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27050#issuecomment-374159479
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel  Hello again!

1. I have done complete new installation using 17.09 and doing channel update (still 17.09) before installation. I encountered #27307 and hence created a reduced configuration.nix. Installation was successful.  

After boot into the system, I could confirm this problem to exist for 17.09 stock.
This version did NOT contain the workaround for this bug in configuration.nix.  


2. Afterwards, I replaced configuration.nix with uncut version, replaced the "nixos" alias with current 18.03 channel and did "nixos-rebuild -Q test".  
After several hours due to qt5-webkit required to be built, the upgrade finished without error. I did "nixos-rebuild -Q switch" and rebooted. After reboot into 18.03, I couldn't reproduce the problem.  

This was also  WITHOUT workaround lines in configuration.nix.

3. Afterwards, I booted into 17.09 profile and can confirm that the bug still existed there.

Screenshots: https://imgur.com/a/WuidZ
Both configuration.nix: https://gist.github.com/cx405/d628b9c12b6f7b5f58053a2efb94dbe5

So, I can assume:
- this bug exists in current 17.09 amd64+kde image and its channels
- it can be fixed in 17.09 by adding these the lines, I have done many experimentation and reboots
- if the system upgrades to 18.03 using current 18.03 channel, it is fixed

Thus somewhere in 18.03 this bug was fixed in the newer package version, however it went unfixed through 17.09 (including after upgrading with its current channel contents).

I have not yet done "nix-collect-garbage -d", but I think this will change nothing.

Now, I don't know NixOS policy, so I can't answer for 17.09 - if this should be patched and backported to 17.09 or left broken there requiring manual fix. For 18.03, no fix seems to be required.
