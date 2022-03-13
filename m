From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-generator: init at unstable-2018-03-15
Date: Sun, 13 Mar 2022 02:02:31 +0000
Message-ID: <81200.c1066005258@nixpkgs.nixlore.dev>
In-Reply-To: <81200@nixpkgs.nixlore.dev>
References: <81200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81200#issuecomment-1066005258
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to get a custom EDID working for a couple of days, and have been documenting my progress with an eye towards upstreaming it in some form, but I'm stuck on two issues:

- https://github.com/edrex/custom-edids/issues/1
- https://github.com/edrex/custom-edids/issues/2

Do you mean a function in nixpkgs.lib to generate an EDID?

I haven't been successful yet (and there may be some hard reason why I won't be, in display capabilities), so it's hard to know if this is right, but it seems like a good progression for customizing your EDID is:

 - Try loading a barebones one from edid-generator, if available, with the mode you want. (if not, gen with cvt | edid-generator). I haven't gotten this to work with the debug interface (sway/wlroots still shows the old edid, need to dig into that code to find out why).
 - Once that's successful, start with a stock EDID from your display or a similarly-spec'd one (https://github.com/linuxhw/EDID) and copy the DTD you want from the above, into one of the four 18-byte regions. this could be automated with a simple script.

At the very least, I'd like to add a specific NixOS kernel option for adding a custom EDID file, since doing it using extraParams is a bit complicated (I haven't gotten it working yet, this was my attempt so far: https://github.com/edrex/nixos-config/commit/c7c5f82e18f3b7cfcfe165042f6a2e51fcb3f375)
