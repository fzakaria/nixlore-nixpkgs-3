From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SLiMlock needs suid
Date: Sun, 20 Mar 2016 23:51:49 +0000
Message-ID: <2954.c199061538@nixpkgs.nixlore.dev>
In-Reply-To: <2954@nixpkgs.nixlore.dev>
References: <2954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2954#issuecomment-199061538
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slimlock now uses pam.

slock has no support for pam. There is no support for suid bits in the nix store because it is world-readable and then every user could use these programs to gain root access.
So to package slock, it would have to be patched with pam, which is probably not worth the effort.

Resolved @zimbatm
