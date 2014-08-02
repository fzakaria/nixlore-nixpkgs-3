From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot from USB fails on MacBook5,1
Date: Sat, 02 Aug 2014 14:40:21 +0000
Message-ID: <3431.c50964472@nixpkgs.nixlore.dev>
In-Reply-To: <3431@nixpkgs.nixlore.dev>
References: <3431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3431#issuecomment-50964472
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it worked.

I formatted my USB flash drive with Disk Utility choosing "MS_DOS (FAT)" format and Master Boot Record.  I could not label it with "NIXOS_14.04", it only accepted "NIXOS" as a valid label.  So i had to edit _loader/entries/nixos-livecd.conf_ file to have there `root=LABEL=NIXOS`.  After that i was able to boot from the flash drive.
