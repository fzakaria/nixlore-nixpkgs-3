From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x11 service: bspwm limit sxhkd freqency
Date: Mon, 29 Feb 2016 23:34:06 +0000
Message-ID: <13522.c190450205@nixpkgs.nixlore.dev>
In-Reply-To: <13522@nixpkgs.nixlore.dev>
References: <13522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13522#issuecomment-190450205
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm 

I have experienced this both on Arch Linux and NixOS.
Currently, I am using lightdm, and my default shell is zsh

The main problem seems to be that in certain scenarios, buffers between sxhkd and bspwm fill, thus creating a lag. 

https://github.com/baskerville/bspwm/issues/197 explains the solution fairly well, but with fish instead of, in my case, zsh. 

> bspc pointer with button 1-3 extremely slow when using fish
> 
> That's because sxhkd will re-execute your shell (which will run the specified command command) for every input event and fish probably has a long startup time. You can start sxhkd with the -f FREQUENCY option to reduce motion event frequency but you should really just set a faster shell (I'd just use sh). You can set sxhkd's shell independently using the SXHKD_SHELL environment variable.

Please note, in my experience, no matter how how I set SXHKD_SHELL (sxhkd falls back to SHELL if SXHKD_SHELL is empty), running sxhkd from withing X11 never results in an issue.

If you're looking to recreate the issue, run sxhkd with `SXHKD_SHELL=/run/current-system/sw/bin/zsh sxhkd` in your .xprofile. This seems to be a "worst case."

Why the solution works:
- the -f argument on sxhkd limits how quickly it will run commands, allowing bspwm to react to any commands before more get queued up. _On my moderately powerful desktop, this made the huge difference._
- setting SXHKD_SHELL to /bin/sh creates a much more consistent and reliable environment for sxhkd. _On my slow laptop, this made the huge difference, where zsh was used by default._
