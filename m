From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Server no longer starts up
Date: Fri, 28 Oct 2016 15:22:51 +0000
Message-ID: <19930.c256949988@nixpkgs.nixlore.dev>
In-Reply-To: <19930@nixpkgs.nixlore.dev>
References: <19930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19930#issuecomment-256949988
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting will break gdm 3.22.
`xkbdir` is needed for all display managers that eventually start x (including wayland dms that start x user sessions).
Generating a wrapper for X and setting the xkbdir there would certainly be cleaner. 
Things like `loglevel` and `termiate` are dm-specific, so they should be moved to the dm's that need them.

I also vote for removing the `vt` option. Only in single user environments where the login screen is replaced by the user session after logging in, it will do what you expect. In other configurations it seems unwanted to me:
- Display managers that run on x will be started on the configured vt. If the dm starts a second X for the user session, it will fail because the vt is already in use.
- Display managers that run on wayland will run on the first available vt. If they start a separate X session for the user, that one will be started on the configured vt. This fails when more than one user logs in. It also fails if you configure vt = 1.

Setting `vt = 7` is probably there because "x has been there for decades" and we don't want to surprise users. But as described above, this legacy behavior only works for legacy dms with x.
