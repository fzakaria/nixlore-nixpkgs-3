From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "fetchzip and friends: Set "name" to "source" by default"
Date: Wed, 01 Nov 2017 09:35:58 +0000
Message-ID: <31004.c341053183@nixpkgs.nixlore.dev>
In-Reply-To: <31004@nixpkgs.nixlore.dev>
References: <31004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31004#issuecomment-341053183
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original commit is now in master, though some fallback hasn't been resolved yet.  Some of it are just uncovering of force-updated git tags upstream and similar stuff, some are packages assuming that the name of the source has a particular format &ndash; with some special cases where you have *multiple* sources and thus get a new name collision during unpacking (example: [dmd](https://nix-cache.s3.amazonaws.com/log/x05n253kq0qadaypglx30j147sd8cy4z-dmd-2.067.1.drv)).

Having the less descriptive name is a disadvantage.  Perhaps in future we could devise a nicer scheme for default naming that's also consistent among all the fetching mechanisms...
