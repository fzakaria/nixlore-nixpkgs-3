From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux>3.19.x fails to mount root ZFS on NVMe during stage 1
Date: Mon, 16 Nov 2015 18:14:05 +0000
Message-ID: <11003.c157123904@nixpkgs.nixlore.dev>
In-Reply-To: <11003@nixpkgs.nixlore.dev>
References: <11003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11003#issuecomment-157123904
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been a while since I hacked on the udev boot stuff, but `udevadm trigger` is supposed to get the device drivers to emit events, and then `udevadm settle` waits for all of the events to clear. 

I wonder if the `--trigger=add` is right?
