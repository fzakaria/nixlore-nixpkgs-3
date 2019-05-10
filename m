From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Fri, 10 May 2019 21:47:45 +0000
Message-ID: <60788.c491439804@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-491439804
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kampka can you please elaborate on what backup and control needs you have that won't work with `/var/lib/mastadon`?
 
Sure.
1. On systems I maintain, `/var/lib` is typically not located on a large partition. Separate partitioning enables flexible backup strategies like snapshotting dedicated partitions, enables better security mount options (noexec, nodev, etc.), makes storage easier, eg. prevents root from running out of space because someone uploaded to may gifs, etc.

2. `/var/lib/mastodon` is a magic string that can't be referenced in other services and configurations, eg. backup and monitoring. This makes it's use quite inconvenient and is in my opinion not idiomatic for a nix module. Basically, it complicates a lot of things down the line for no gain whatsoever.
