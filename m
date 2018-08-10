From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Makes iso image compatible with *wrong* UEFI.
Date: Fri, 10 Aug 2018 01:58:16 +0000
Message-ID: <35528.c411952184@nixpkgs.nixlore.dev>
In-Reply-To: <35528@nixpkgs.nixlore.dev>
References: <35528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35528#issuecomment-411952184
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Closing*.

I'm thinking that this should be attempted, **but only if the installer image can know about the situation**. This probably means doing some EFI shenanigans (another loader+config which appends information to the kernel command line) so the installer can then warn and/or (through nixos-generate-config) setup a config option for this particularly bad behaviour.
