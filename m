From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.21.1 -> 0.22.0
Date: Sat, 11 Aug 2018 15:49:03 +0000
Message-ID: <44882.c412283478@nixpkgs.nixlore.dev>
In-Reply-To: <44882@nixpkgs.nixlore.dev>
References: <44882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44882#issuecomment-412283478
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've made some changes (including changes to all-packages.nix).

Thanks :)

> The serious problem is that the file **init.txt**, which defines the crawl configuration (including language), is loading from the nix store.  Thus, it is not possible to play with a configuration other than the default configuration :cry:

That sounds like it really should be a user-configuration and not part of the package. It would be best to fix that. But if its not a regression and you don't want to spend the time, I'm happy with the PR as-is.

I'm not sure why you made the `all-packages.nix` change, but I don't have much of an opinion about that either way. The old way had the advantage/disadvantage that an override to `crawl` would automatically propagate to `crawl-tiles`.

> **init.txt**

By the way, stuff like code, filenames etc. is usually enclosed in backticks in markdown, like this: \`init.txt\` (`init.txt`). You can also enclose larger code segments in three backticks:

```
multi
line
```

@grahamcofborg build crawl crawl-tiles
