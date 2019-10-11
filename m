From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Fri, 11 Oct 2019 11:45:44 +0000
Message-ID: <70352.c541030730@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-541030730
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just because upstream feels that systemd needs to be docker replacement doesn't mean we have to impose that bloat on our users.

gave me another impression than

> Because they are useful even without systemd-importd. E.g. nixos-container uses them. Also, the bloat doesn't come from those programs but from dependencies like gnupg.

Thank you for explaining that. 

> Using guiSupport = false is actually likely to lead to an increase in system closure size, because many users will end up with 2 builds of gnupg in their closure.

Only for those who use `gpg`, and then it's about +10Mbyte. But doing that decreases the deps of `systemd` by a lot (to the point that `systemd` from this pr has less deps in total than normal `gnupg` alone). I gott that you have both an issue with depending on any form of `gpg` and a personal dislike for how it is made. I've asked multiple questions, but I was not able to answer them based from your feedback. So: what does it take to have you not opposed to making `machinectl` working? Is the current state stripped enough from bloat, or is there some dep left which hurts a sleek base system?
