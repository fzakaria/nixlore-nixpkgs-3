From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Wed, 08 Feb 2017 04:09:28 +0000
Message-ID: <22241.c278224089@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-278224089
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ninegua I was on 4.9.6.  You can't really fix a specific version, I was just out of date by a couple of weeks.  You can pick between the packages in nixpkgs, which right now include 4.4, 4.9, etc.

I just updated to latest master, which should be close to what you're using, and tested it with 4.9.8.  Everything seems to be working fine for me, but I'm using a 290...

Can you see if you can get a full text log from one of your boots where it crashed?  You can use `journalctl -b -1` to get the previous boot, etc.  When does it crash exactly?  It should go:

1. Stage 1
2. Stage 2
3. KMS transition (tty goes high res)
4. Xorg startup

I'm guessing it's either at 3 or 4, but if you see the tty go high res before the crash, then it would be 4.

The only real difference in my config is that I just have the one `videoDriver` (no modesetting), but that shouldn't make a difference.
