From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add "/run/current-system/sw/bin" to the default search path returned by "getconf CS_PATH"
Date: Thu, 06 Jun 2013 09:03:25 +0000
Message-ID: <586.c19032912@nixpkgs.nixlore.dev>
In-Reply-To: <586@nixpkgs.nixlore.dev>
References: <586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586#issuecomment-19032912
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, you are right that the path returned by `getconf` should probably be configurable in some way, so that people who don't have `/run` (or don't want it for some reason) can change these values. In my humble opinion, the best solution for this issue would be for glibc to return getenv("PATH"), and to fall back to these built-in defaults only if $PATH is unset. Anyone who feels strongly about this issue is more than welcome to extend and/or replace the hack I've suggested.

Still, for the time being it seems like hard-coding `/run/...` is the easiest way to work around the problems some of us NixOS users have had, and it's probably not going to cause any problems for non-NixOS-users either.

Since there was no objection to this patch being merged, I'll close the pull request now.
