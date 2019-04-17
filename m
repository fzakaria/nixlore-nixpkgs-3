From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/light: add control options
Date: Wed, 17 Apr 2019 04:45:55 +0000
Message-ID: <59742.c483935208@nixpkgs.nixlore.dev>
In-Reply-To: <59742@nixpkgs.nixlore.dev>
References: <59742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59742#issuecomment-483935208
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should not be necessary, as systemd already handles this.

This has the advantage of not needing systemd, being configurable (instead of using some magic clamping), and setting brightness even before systemd starts, which seems like a nice addition to me.

Though, the problem in NixOS is that with systemd, systemd will override the backlight anyway, so I agree that either this piece of code does not belong to NixOS, or, alternatively, this should disable `systemd-backlight` when enabled.

> I'm not sure we actually want to include these sorts of options in NixOS as they increase evaluation time for each user, and are not very complicated. I would prefer we add documentation to the wiki on how to do this.

By that logic NixOS should not have any optional services in `baseModules` (which was discussed multiple times before and rejected). They might not be very complicated, but I imagine that enabling one declarative option as opposed to copy-pasting the same code between configs is the reason NixOS exists.

My only other nitpick is the same as the one by @Synthetica9 above.

Otherwise, this LGTM.
