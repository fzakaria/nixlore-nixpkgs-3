From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: Fix build for systems without PIE support (armv7l 32 bit)
Date: Sat, 26 Dec 2026 18:55:23 +0000
Message-ID: <607723.c8100746159@nixpkgs.nixlore.dev>
In-Reply-To: <607723@nixpkgs.nixlore.dev>
References: <607723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607723#issuecomment-8100746159
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226185523.efuGHy7NHt7a4dp5He_6j6EYahkuwyglMOJVHSI2jwc@z>

Thanks for doing this, though I'm questioning whether for now it's a bit simpler to just scope done the static-pie hack to platforms that are absolutely sure about and are deployed commonly (e.g. only apply the flag override for aarch64/x86/x86_64). That should allow to To ublock the 32 bit arm configurations without having to address the harder architectural questions just now...

The additional readelf sanity check makes sense to me, though the changes to lib.systems don't seem obviously correct. Maybe it's fine since static pkgs are only GCC at the moment but maybe there's a better approach there but what happens if e.g. the support becomes GCC version dependent and the driver issue is fixed down the line?
