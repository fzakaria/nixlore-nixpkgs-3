From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix rtcwake(8) to search $PATH for shutdown(8)
Date: Fri, 02 Jan 2015 16:39:58 +0000
Message-ID: <5523.c68540384@nixpkgs.nixlore.dev>
In-Reply-To: <5523@nixpkgs.nixlore.dev>
References: <5523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5523#issuecomment-68540384
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens:
- My initial thoughts exactly, hence my first, hackier, PR #5505, but then decided I was just being paranoid. There's no setuid or other magic going on in the chain. `rtcwake` (here) requires root privileges to write to the RTC alarm: if an attacker doesn't already have root, this won't give it to them.
- Patch `reboot`? I'm afraid I'm not sure what you mean. If you're referring to `_PATH_REBOOT` in `pathnames.h`: that appears to be part of that historical... fun I mentioned earlier. It smells like dead code and I'm quite sure [shouldn't even be there](https://git.kernel.org/?p=utils/util-linux/util-linux.git;a=commit;h=0ff9e65ea30ee7e3548d11992a180d95d0a02fe9). I'll probably just send a patch upstream to remove it entirely.
