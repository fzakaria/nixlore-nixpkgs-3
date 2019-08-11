From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.crashDump.enable = true` severely overheats CPU
Date: Sun, 11 Aug 2019 07:28:28 +0000
Message-ID: <66464.c520206831@nixpkgs.nixlore.dev>
In-Reply-To: <66464@nixpkgs.nixlore.dev>
References: <66464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66464#issuecomment-520206831
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `"idle=poll"` parameter passed in the module (`nixos/modules/misc/crashdump.nix`) sounds like it might stress the CPU (on a quick glance).  The commit introducing it (a9e5d1ab5) doesn't offer much explanation; perhaps it will be fine without the parameter, at least in your case.  Other than that, I don't think I'm able to help with this.
