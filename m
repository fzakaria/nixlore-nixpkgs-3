From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome3: add sound-theme-freedesktop
Date: Sun, 03 Nov 2019 16:18:28 +0000
Message-ID: <71416.c549153530@nixpkgs.nixlore.dev>
In-Reply-To: <71416@nixpkgs.nixlore.dev>
References: <71416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71416#issuecomment-549153530
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding the following seems to be sufficient to make the sound work.
> 
> ```nix
> virtualisation.qemu.options = [ "-soundhw hda" ];
> ```
> 
> Though for some reason, when QEMU is run, it starts acting as a monitor and it is mixed with the output. But Spotify triggers that too, so maybe it is irrelevant.

Ok, it does seem to have system sounds now from themes. However it's pretty strange that system sounds start off as muted, I believe you noticed this also.

What I did to test was:
1. build vm with gnome3 config
2. opened sound pane in g-c-c
3. made sure system sounds were all the way up
4. played with volume slider in the shell

Without this change, even if you set a sound theme you won't get the alert sound (drip).

@jtojnar Similar findings?
