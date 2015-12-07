From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user stopped working
Date: Mon, 07 Dec 2015 19:03:42 +0000
Message-ID: <11480.c162625533@nixpkgs.nixlore.dev>
In-Reply-To: <11480@nixpkgs.nixlore.dev>
References: <11480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11480#issuecomment-162625533
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug is pretty severe and many people who might not have noticed it yet may be affected by it. We really should fix it before they notice it the hard way. Maybe many issues users have refer to this one. @peti for example stumbled upon it by accident because of a grub fail https://github.com/NixOS/nixpkgs/issues/11521. I noticed it because `su` stopped working. @DamienCassou (still waiting for confirmation) isn't able to login. This bug is hard to track down and many users might be looking for a solution for their weird problem right now.

I am kinda horrified by the idea of having this bug triggered on a server machine. It will unmount `/run/keys` (not nice if you deploy all your secrets via `nixops`) and unmount `/run/user/*` likely rendering your system to a brick that cannot be accessed via ssh any more. Not mentioning terminal/VNC or any service using setuid programs.

I don't mind the many rebuilds caused by it, because if you are building from master you are already rebuilding your whole system every two weeks due the vast amount of changes.
