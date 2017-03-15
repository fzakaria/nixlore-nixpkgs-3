From: "alecmev" <alecmev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sublime Text 3 failing to invoke gksu
Date: Wed, 15 Mar 2017 00:04:48 +0000
Message-ID: <23816.c286600515@nixpkgs.nixlore.dev>
In-Reply-To: <23816@nixpkgs.nixlore.dev>
References: <23816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23816#issuecomment-286600515
X-GitHub-Login: alecmev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, added that, but nothing has changed, same error. Thing is, `gksu` works by itself, even though `libgksu` refers to `/run/wrappers/bin/su`. On my system `su` is in `/var/setuid-wrappers`, not `/run/wrappers/bin`. Are you unable to reproduce this?

Just in case, I'd like to point out that I'm using unstable, where it's `/run/wrappers/bin/pkexec` (master) instead of `/var/setuid-wrappers/pkexec` (16.09), while the rest of my system is on 16.09. Not sure if that could be contributing to the problem I'm having.
