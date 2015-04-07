From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Tue, 07 Apr 2015 22:26:25 +0000
Message-ID: <7132.c90749099@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-90749099
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(@lethalman this isn't a PR ;) It's an issue regardless of the new boot system or the old)
From what I've seen, ChakraOS (the ISO that did work) has a somewhat similar kernel command line compared to NixOS.

It must be some incompatiblity with UEFI and something that's loaded in stage 2... somehow. Too bad the debug output didn't give us much. I'm still wondering how to determine whether this is a kernel-freeze or whether this has something to do with some systemd service.

Just to be sure, I presumed the system will not show something after 90 seconds? Is this indeed correct? I noticed in the screenshots that the last line isn't interrupted abruptly.

Could you add the following to the commandline: `systemd.unit=rescue.target`? That way systemd will only try to start a shell. Maybe it's best to come on IRC [#nixos on freenode](https://webchat.freenode.net/) for further help. I'm usually on in the evening GMT+1.
