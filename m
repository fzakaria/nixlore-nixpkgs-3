From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Thu, 27 May 2021 14:53:11 +0000
Message-ID: <86967.c849701946@nixpkgs.nixlore.dev>
In-Reply-To: <86967@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#issuecomment-849701946
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well when I originally made this #95406 wasn't even created yet. I'm not entirely convinced the `depends` option should require there be no trailing slash, but I've implemented this and force-pushed (I also rebased against master). However, I still think we should normalise the paths, mainly because it's more obviously correct (and less likely to break). We still need to add a slash at the end of all the paths, with `normalisePath` we just get the guarantee that we won't add one too many. And the `device` option still needs to be normalised (it can't require no slash at the end since it's not guaranteed to be a path).
