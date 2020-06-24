From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nixos/systemd-boot: boot counting and automatic fallback
Date: Wed, 24 Jun 2020 14:44:34 +0000
Message-ID: <84204.c648865374@nixpkgs.nixlore.dev>
In-Reply-To: <84204@nixpkgs.nixlore.dev>
References: <84204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84204#issuecomment-648865374
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey!

I was trying to implement boot assessment independently, completely oblivious to this PR, and amazingly, we arrived at much of the same developments on many points!

They are a few things which I have/would have done differently though:

- I intended on creating a `boot.assessment` option, independently from `systemd-boot`, since other bootloaders have a similar support (like the `fallback` option of grub)
- For the `default` issue, my first intuition was that the `systemd-bless-boot.service` would change the content of `loader.conf` and set the `default`. This has the advantage that people can still rollback to a previous profile, and if this profile is "bad", it would rollback a generation further, and so on.
- Another possibility, is to upstream a change to systemd-boot that filters out or reorder every entry that do not have any tries left.
- I would like to implement a `boot.assessment.requiredUnits` that automatically blesses the boot as "bad" when they fail, or reboot the system (still WIP on my end)

In any case, I'm willing to participate in this PR in any way I can! (I'm available in Matrix/IRC)
