From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user stopped working
Date: Sun, 06 Dec 2015 22:10:49 +0000
Message-ID: <11480.c162353384@nixpkgs.nixlore.dev>
In-Reply-To: <11480@nixpkgs.nixlore.dev>
References: <11480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11480#issuecomment-162353384
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only machine where I have this problem is the one with `programs.ssh.startAgent = false`. However this might be a workaround but systemd 227 still is broken and shouldn't be put into a stable release.

@DamienCassou do you have unmount errors in your journal? Once systemd unmounted everything I wasn't able to `su` nor to `systemctl --user` (cause it unmounts /run/user/\* as well). That is why I don't think that this is offtopic @dezgeg. And I have got the same misleading pam errors.
