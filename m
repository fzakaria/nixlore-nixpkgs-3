From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added boot.initrd.logCommands and boot.logCommands in order to log the command output from early userspace in stage-1 and stage-2
Date: Fri, 19 Feb 2016 11:43:22 +0000
Message-ID: <13119.c186183578@nixpkgs.nixlore.dev>
In-Reply-To: <13119@nixpkgs.nixlore.dev>
References: <13119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13119#issuecomment-186183578
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These messages are just stored temporarily and when you reboot, the messages disappear. That's why it's in `/run/log` atm.

Or if you're asking in general, the only thing you know is that these messages happened when you booted the current session. But that's better than nothing, which is what is currently available now.

Previously I had added a `sed` and `awk` to add date times, but something didn't work there.
