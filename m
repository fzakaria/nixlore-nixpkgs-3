From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfce4-14: add xfce4-volumed-pulse when not using the desktop
Date: Sun, 06 Oct 2019 19:27:52 +0000
Message-ID: <70537.c538779491@nixpkgs.nixlore.dev>
In-Reply-To: <70537@nixpkgs.nixlore.dev>
References: <70537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70537#issuecomment-538779491
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Commit message should lead-in with `nixos/xfce4-14`.
> 
> Can we add a comment that it's a "superfluous additional daemon" that only makes sense to add if we're not using the desktop? Conditional logic might not communicate this down the timeline.
> 
> Perhaps in a `let in` have it as `pulseaudioDaemon = ....` with the comment for clarity.

I added a comment. Not `let` because the two alternative are not "homogeneous" in my opinion.

I am also in favor of backporting it. That was a regression for me when upgrading from 19.03.
