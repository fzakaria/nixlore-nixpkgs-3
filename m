From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read-only etc
Date: Sat, 02 Jan 2021 19:45:55 +0000
Message-ID: <3192.c753521052@nixpkgs.nixlore.dev>
In-Reply-To: <3192@nixpkgs.nixlore.dev>
References: <3192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3192#issuecomment-753521052
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In fact we already solve this with symlinks for dynamic files, for example:
> 
> ```
> lrwxrwxrwx 5 root root 13 Jan  1  1970 /etc/static/cups -> /var/lib/cups
> ```
> 
> (and yes, I know that I was suposed to work on this, shame on me ;_;)

So maybe we could start by turning `/etc/{passwd,shadow,group,subuid,subgid}` into symlinks to files in `/var/lib/nixos/` ?
This would allow people with mutable users / passwords to keep their setup, but also allow for a fully static etc.
The next step would then be an option which turns /etc into a symlink to the store.
