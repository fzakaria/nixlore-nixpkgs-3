From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] truffleHog: init at 2.0.91
Date: Sat, 12 May 2018 15:03:04 +0000
Message-ID: <40391.c388561096@nixpkgs.nixlore.dev>
In-Reply-To: <40391@nixpkgs.nixlore.dev>
References: <40391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40391#issuecomment-388561096
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx guys; the newer python module structure looks a lot cleaner and nicer!  I've refactored this into four commits: the first one moves `smmap2`, the second `gitdb2`, the third `GitPython`, and the last one `truffleHog`.

`smmap2` and `gitdb2` come from the same repo as `smmap` and `gitdb`, but they're different packages on pypi and have different import names.  It looks like `GitPython` is the only one that was using these, at least within nixpkgs; I know what generally prefer to keep as few versions as possible (ideally just 1), but for majors do we usually drop them or leave them around in case someone is using them?  At least within NixPkgs I think it'd be OK to delete the `smmap` and `gitdb` packages.
