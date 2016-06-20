From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux>3.19.x fails to mount root ZFS on NVMe during stage 1
Date: Mon, 20 Jun 2016 21:45:23 +0000
Message-ID: <11003.c227279458@nixpkgs.nixlore.dev>
In-Reply-To: <11003@nixpkgs.nixlore.dev>
References: <11003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11003#issuecomment-227279458
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue right now.

I don't have an issue on 3 physical machines (laptop, pc).
I have issues inside VM on XEN.
- rootdelay didn't work for me
- udev.event-timeout=120 didn't work for me
- rd.udev.event-timeout=120 didn't work for me

If I boot machine and pass kernel param ``boot.shell_on_fail` and login, wait a moment and than "ctrl+d" it will load the system properly. So this might be some async/race condition here as mentioned.
