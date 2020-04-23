From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nixos/systemd-boot: boot counting and automatic fallback
Date: Thu, 23 Apr 2020 17:57:09 +0000
Message-ID: <84204.c618551916@nixpkgs.nixlore.dev>
In-Reply-To: <84204@nixpkgs.nixlore.dev>
References: <84204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84204#issuecomment-618551916
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Sure, just rebased. There haven't been any relavent changes to `systemd-boot` in the meantime.

Since I haven't received any response about the menu ordering here systemd/systemd#15256, I'll send a patch upstream to see if that sparks any discussion.

I also recently patched `systemd-boot` to ignore default entries which have no tries left. That allows me to remove the hack where I commented out the default setting in `systemd-boot-builder.py`. I'll see if I can get any upstream feedback on whether the original behavior was intended or not.

Just to be clear, the logic is now this: We select the default entry specified in `loader.conf` (which should be the current generation), unless this entry has zero tries left. In that case, we select the entry with the highest `id` (entry filename--basically, generation number) which has a nonzero number of tries left.

Upstream PR here: https://github.com/systemd/systemd/pull/15577
