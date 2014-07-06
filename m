From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Sun, 06 Jul 2014 08:17:42 +0000
Message-ID: <2821.c48105802@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-48105802
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry but what's the advantage of systemd-sysusers?

On Sun, Jul 6, 2014 at 7:51 AM, Rickard Nilsson notifications@github.com
wrote:

> mutableUsers=false is not broken for "non-clean" disks. It always replaces
> /etc/passwd with a static one from the nix store. Uid collisions are
> therefore guaranteed not to happen.
> 
> The systemd way could be nice, but I guess the uids would be
> unpredictable? If you, like me, have /etc on tmpfs, systemd would assign
> new uids on each boot (if users had been added/removed). Of course, if
> there's a way to specify uids in sysusers.d then that could be solved.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-48103655.

## 

www.debian.org - The Universal Operating System
