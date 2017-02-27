From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Start new systemd services explicitly?
Date: Mon, 27 Feb 2017 13:29:37 +0000
Message-ID: <23221.c282719794@nixpkgs.nixlore.dev>
In-Reply-To: <23221@nixpkgs.nixlore.dev>
References: <23221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23221#issuecomment-282719794
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra well, in part it feels like a ["flash of unstyled content"](https://en.wikipedia.org/wiki/Flash_of_unstyled_content) issue like the bad ol' days of web programming: in an ideal world, I'd have an EC2 API that looked like `RunInstances : NixOS-Config -> Running-Machine`. In practice, my best approximation at that is userdata, and it's not too unreasonable of an approximation, but if we let the machine boot to `multi-user.target` before applying the configuration, you get a brief glimpse (that you can SSH into and is otherwise observable) of an incidental configuration that nobody asked for except whoever built the AMI you're using. It also increases total startup time, of course. Why don't we want to reconfigure the system while it's still booting?

It seems like calling `daemon-reload` in the middle of `multi-user.target` starting up should cause it to learn about new `multi-user.target` dependencies without much hand-holding, but that doesn't seem to be the case.

I'll take a look at `system-update.target` though. Sounds potentially interesting, but also a bigger rework of the current machinery.
