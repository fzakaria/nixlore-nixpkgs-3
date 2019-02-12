From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] NixOS Xorg service: should we remove `intel` from default `videoDrivers`
Date: Tue, 12 Feb 2019 00:31:29 +0000
Message-ID: <55520.c462555126@nixpkgs.nixlore.dev>
In-Reply-To: <55520@nixpkgs.nixlore.dev>
References: <55520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55520#issuecomment-462555126
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arch's wiki mentions a few things we may wish to confirm/check-if-still-accurate:

https://wiki.archlinux.org/index.php/intel_graphics

For example the wiki claims:

> Also, the modesetting driver will not be benefited by Intel GuC/HuC/DMC firmware.

Presumably this is a limitation and not a feature ("no extra firmware bits needed, yay!").

---

Regardless I've been just using `modesetting` by itself for a while now.  xf86-video-intel HAS been receiving updates lately (last few weeks), so I'm honestly not sure what Intel is expecting folks to be using? And there's the tearing issue w/chrom{e,ium}, although maybe there's a good solution there :).

Yes users can specify the previous behavior but it'd be nice to provide best out-of-the-box experience possible! :)
