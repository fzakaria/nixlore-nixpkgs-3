From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot-builder fails when fwupd is present
Date: Mon, 07 Jan 2019 09:30:57 +0000
Message-ID: <47640.c451874075@nixpkgs.nixlore.dev>
In-Reply-To: <47640@nixpkgs.nixlore.dev>
References: <47640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47640#issuecomment-451874075
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened to me yesterday after performing an update via `fwupdmgr update`(it seems that the directory is only created when updates are performed).
After getting this error during `nixops deploy` (I use `nixops` to manage my local machine and remote servers) I proceeded to reboot the machine only to find out that all valid boot entries were removed from the bootloader and I had to fix the install from a LiveUSB
