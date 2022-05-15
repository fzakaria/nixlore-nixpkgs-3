From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Sun, 15 May 2022 21:34:46 +0000
Message-ID: <72970.c1127043501@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1127043501
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK, this is not the case. The only splitting done is to check each device in `waitDevice` separately, there is nothing altered beyond that one function.

It does look like the root filesystem is mounted by the script instead of through systemd though, which could very well be why it works for people that use it for their root filesystem.

Unfortunately I have no way to test this myself other than trying to install a new copy of NixOS on it, but it's the only thing that I can see that's actually different from what everyone else here is doing. I'm going to try and see if there's a way to create a `systemd.mounts` entry that will search for each device individually instead of all at once. At least until systemd fixes the bug on their side.
