From: "superm1" <superm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Mon, 23 Apr 2018 21:46:50 +0000
Message-ID: <39386.c383733707@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-383733707
X-GitHub-Login: superm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @Moredread  I think was who you were wanting from that thread.

I do think that is on the right path with those fixes linked in https://github.com/Moredread/nixpkgs/commit/67250f386d73e4a71b30271a6e1b09f7566442d1

Does NixOS mount the ESP read-only by default?  If so, a quick experiment to `mount -o remount,rw` should be able to fix it locally with those other fixes @Moredread linked.  If that does help I think a patch is needed for fwupdate to detect it's mounted readonly and remount it read/write to help with this NixOS issue.
