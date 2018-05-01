From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Tue, 01 May 2018 00:16:14 +0000
Message-ID: <39386.c385566343@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-385566343
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superm1 I mount /boot with default options.

Effectively those are (when running ` mount` ) `rw,relatime,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro`

**Edit:** Making everything group, but not user or world, writable with fmask=0202,dmask=0202 also works, so I guess the group permission is important there, not the user permission. Any idea why that is? `ls -lah /boot` shows that all files and directories are owned by root:root, so I have no idea why it doesn't work...

**Edit 2:** I thought it works with 1.0.7, but it doesn't.
