From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 23:14:21 +0000
Message-ID: <513364.rc3408739672@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3408667989@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3408667989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408739672
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613231421.MRQhv7pGU4xWrrhaRWuFGqS5zHf7SDP76_rESnAebtk@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,414 @@
> [...]
> +    "--with-tclConfig=${tcl}/lib/tclConfig.sh"
> +    "--with-tkConfig=${tk}/lib/tkConfig.sh"
> +    # WARNING: The LinuxCNC binary you are building may not be distributable due to a license
> +    # incompatibility with LinuxCNC (some portions GPL-2 only) and Readline version 6 and greater
> +    # (GPL-3 or later).
> +    "--enable-non-distributable=yes"
> +  ]
> +  ++ lib.lists.optional enableUspace "--with-realtime=uspace";

I'm fine to take this change, was there anywhere an authoritative decision that the short form is to be preferred in the nixpkgs? My personal preference is the longer form to be explicit about the output being a list.
