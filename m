From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Sun, 15 May 2022 17:15:48 +0000
Message-ID: <72970.c1126981338@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1126981338
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing it's failing in this block, likely due to it not being able to check the RAID device.

Hmm... Well this is happening in stage 2. In fact if I add the "nofail" option then my system boots up fine and I can log in before it even finishes timing out.

This might be because I'm mounting it as `/data` instead of a required root partition?
