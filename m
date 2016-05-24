From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: ensure TERMINFO is set before user shells are run
Date: Tue, 24 May 2016 08:49:28 +0000
Message-ID: <15384.c221205596@nixpkgs.nixlore.dev>
In-Reply-To: <15384@nixpkgs.nixlore.dev>
References: <15384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15384#issuecomment-221205596
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you were a bit too fast with this one. The variable TERMINFO_DIRS _is_ set before starting the user shells [1]. 
Setting TERMINFO as in this PR breaks the intended config of nixos, because ncurses reads TERMINFO_DIRS only if TERMINFO is not set [2].
If you have, like me, rxvt_unicode.terminfo installed in the user environment, then it is not found because of this setup.

I have tested my remote server with a fish install, and it work perfectly without this patch.
Could you please revert it ?

[1] https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/environment.nix#L37
[2] http://man7.org/linux/man-pages/man5/terminfo.5.html, section "Fetching Compiled Descriptions"
