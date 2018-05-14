From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Completely freezes when shutting down / rebooting / logging out
Date: Mon, 14 May 2018 06:29:18 +0000
Message-ID: <40388.c388710315@nixpkgs.nixlore.dev>
In-Reply-To: <40388@nixpkgs.nixlore.dev>
References: <40388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40388#issuecomment-388710315
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I have an Intel video card, and also an Nvidia video card.

The `services.xserver.videoDrivers` is the default (which is `[ "ati" "cirrus" "intel" "vesa" "vmware" "modesetting" ]`), so I guess it's loading the `intel` driver. [Here is the `glxinfo` for my computer.](https://gist.github.com/Pauan/8d0fe01813a47871bc2711ce4195766a)

When I disable X/sddm/plasma, the same problem happens. [Here is the output of `journalctl` for the non-X attempt.](https://gist.github.com/Pauan/d95bd12697c430ca716c0b2f9a94a387) I'm not sure if it's relevant, but the last on-screen message that I see is `Started mdadm-shutdown.service.`, and after that it hangs.

I tried running `lspci`, but it got stuck at 100% CPU and never finished. When I tried killing it, it refused to be killed, and I got [these `journalctl` messages.](https://gist.github.com/Pauan/e3076e6f105ce620b669b043bc01880e)

It will take quite some time for me to test out other distros to see if it's a problem on them or not.
