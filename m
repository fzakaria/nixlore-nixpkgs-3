From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update redis to 3.0.2 (now that 3 is stable, squash it into default)
Date: Sun, 12 Jul 2015 12:40:28 +0000
Message-ID: <8176.c120718465@nixpkgs.nixlore.dev>
In-Reply-To: <8176@nixpkgs.nixlore.dev>
References: <8176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8176#issuecomment-120718465
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small note (assuming that the changelog is needed due to the security fix): redis has already been updated to 3.0.2 on nixpkgs due to the other commit. But maybe updating the changelog after the code has already been updated is not such a big deal?

Anyhow, this pull request still needs to be merged, since the version bump for the same security fix hasn't been done for redis 2.8. This PR solves that by dropping 2.8

Dropping 2.8 is reasonable since:
- it's nix policy to have only 1 stable version (redis3 was added only while it was a RC)
- redis3 is not a huge break over redis2.8, from the release notes:

> # Migrating from 2.8 to 3.0
> 
> Redis 2.8 is mostly a strict subset of 3.0, you should not have any problem
> upgrading your application from 2.8 to 3.0. However this is a list of small
> non-backward compatible changes introduced in the 3.0 release:
> - The log format was modified. The prefix of each line included the pid
>   in the following format [1234]. Now instead it is 1234:? Where
>   '?' is actually the role of the instance. M for master, S for slave, C
>   if this process is a saving child (for RDB/AOF), and X for Sentinel.
> - The default maxmemory policy in Redis 3.0 is no longer "volatile-lru" as
>   it used to be in 2.8, but "noeviction". The policies behavior is the same
>   (but LRU eviction is much more precise in 3.0), so only the default value
>   changed. Just make sure to specify in your redis.conf what you mean.
