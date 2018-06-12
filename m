From: "aexoxea" <aexoxea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot with LVM + LUKS
Date: Tue, 12 Jun 2018 10:04:21 +0000
Message-ID: <33565.c396536773@nixpkgs.nixlore.dev>
In-Reply-To: <33565@nixpkgs.nixlore.dev>
References: <33565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33565#issuecomment-396536773
X-GitHub-Login: aexoxea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm worried about the comment `# FIXME: get rid of this option.`. Indeed, I needed this option so I hope it won't be removed.

As do I; indeed, I found this issue when working out how to do a LUKS-on-LVM setup. I also found #24289; while I'm not experiencing that issue (and it's not directly related to this), it does demonstrate there are at least a few users out there with this need.

Hopefully, the intent of the `FIXME` was that the correct order to boot would be recognised automatically without the need for that option. If not, then I wanted to second your comment, as there's no reason I can think of to stop allowing LUKS-on-LVM setups, and I wouldn't want to be left with a choice between a bootable system and an update-able one.
