From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nixos/systemd-boot: boot counting and automatic fallback
Date: Wed, 24 Jun 2020 18:16:06 +0000
Message-ID: <84204.c648984300@nixpkgs.nixlore.dev>
In-Reply-To: <84204@nixpkgs.nixlore.dev>
References: <84204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84204#issuecomment-648984300
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson Thanks for the interest! I'll give a few comments on your proposals:

> They are a few things which I have/would have done differently though:
> 
> * I intended on creating a `boot.assessment` option, independently from `systemd-boot`, since other bootloaders have a similar support (like the `fallback` option of grub)

I'm certainly open to something like this. One thing to watch out for is that different boot systems have slightly different fallback behavior.  For instance, once a boot entry is successful on `systemd-boot`, it will then be marked as successfully booting, disabling the counters and then always booting that entry by default--even if it starts failing later. (I believe android's A/B boot system acts similarly). IIRC grub and u-boot always keep the functionality active, falling back to some other entry whenever a boot entry fails a certain number of times.

Certainly something like systemd's `boot-complete.target` would be useful to share across bootloaders, however.

> * For the `default` issue, my first intuition was that the `systemd-bless-boot.service` would change the content of `loader.conf` and set the `default`. This has the advantage that people can still rollback to a previous profile, and if this profile is "bad", it would rollback a generation further, and so on.

Would your proposal be to modify `systemd-bless-boot.service` to do this?  I'm not exactly sure how this would work. When we switch generations, we want `default` to point to the new generation so that a reboot will try the new generation without any user interaction.  But then if it's failing I don't see how `systemd-boot` would select an earlier generation.

> * Another possibility, is to upstream a change to systemd-boot that filters out or reorder every entry that do not have any tries left.

This was my initial change that I made, before I found the new approach for `default`.  It would require convincing upstream that this is proper behavior, which I'm not sure it is: one issue with this is that if all nixos entries are marked as failing, it would then boot some other entry (including potentially something like memtest86).

> * I would like to implement a `boot.assessment.requiredUnits` that automatically blesses the boot as "bad" when they fail, or reboot the system (still WIP on my end)

:+1: Yeah, I'd like to have some easy to set option(s) that guarantee (as much as we can) that an improperly booting system will eventually return to an earlier generation without any further user-interaction.  Like I said earlier, this could involve setting `panic=1` to `boot.kernelParams`, setting `FailureAction=reboot` on necessary services, and ordering necessary services before `boot-complete.target`. We don't want to end up with a "partially booted" system that (for instance) doesn't provide SSH/network access, but also doesn't reboot to try an earlier generation automatically.

> In any case, I'm willing to participate in this PR in any way I can! (I'm available in Matrix/IRC)

Cool! I'll reach out to you.
