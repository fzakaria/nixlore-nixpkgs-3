From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rxvt_unicode.terminfo broken
Date: Wed, 08 Mar 2017 18:16:15 +0000
Message-ID: <23402.c285122187@nixpkgs.nixlore.dev>
In-Reply-To: <23402@nixpkgs.nixlore.dev>
References: <23402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23402#issuecomment-285122187
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a subtle error in the way Zsh handles `TERMINFO_DIRS`. The errors I'm seeing correspond to the `TERMINFO_DIRS` and `TERM` exports in `set-environment`. If I set Bash as the default shell the error is no longer seen. Also, if I put the definitions into `~/.terminfo`, that will also work around the issue in Zsh.

I'll take another look at this later on. If you have any additional diagnostics or questions just let me know.
