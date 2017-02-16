From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab cache directory
Date: Thu, 16 Feb 2017 23:18:54 +0000
Message-ID: <19828.c280496022@nixpkgs.nixlore.dev>
In-Reply-To: <19828@nixpkgs.nixlore.dev>
References: <19828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19828#issuecomment-280496022
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so it seems the sprockets gem tries to touch the file when it's loaded into the cache. However, this requires the file to be writable, so I see some options to workaround:

1. Copy the precompiled cache dir into `/run/gitlab/cache` or similar upon startup, symlink that dir from the gitlab package
2. Copy the precompiled cache dir into the state dir on first start, symlink that into `/run/gitab/cache` and symlink that path from the gitlab package
3. Patch the sprockets gem and remove the `touch` part.

(1) could add some delay upon startup, so I don't like that quite much, but imho it's still better than (2), as this would add some distributed, basically immutable files to the place where I would expect all non-reproducible data, which I would also backup etc. Of all three options, (3) is most appealing to me, but it could also have some side effects, which I forgot to consider, so I'd be happy to hear someone else's opinion on that.

@fpletz As maintainer of the module, I think you have the most experience using it -- what do you think? I am still wondering why you are not having the same problem in your deployment. :-/
