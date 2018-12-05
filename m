From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Wed, 05 Dec 2018 10:49:03 +0000
Message-ID: <50316.c444442602@nixpkgs.nixlore.dev>
In-Reply-To: <50316@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#issuecomment-444442602
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp, @edolstra 
nscd doesn't seem to be too smart in terms of cache invalidation, it only seems to just poll `/etc/(passwd,resolv.conf,hosts)` via `inotify`, and invalidates caches if one of these changed.

I concur with @arianvp, us now manually adding nscd cache invalidations here and there probably won't help much, but is prone to race conditions.

Especially when thinking about environments where hostnames, users or groups are provided via external means (like metadata servers in cloud environments), we simply have no way of knowing when we should invalidate caches.

So we should really disable caching (maybe make it configurable, but disabled by default), and use nscd only as a way to pass in additional nss modules.
