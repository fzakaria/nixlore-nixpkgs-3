From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.platforms is broken
Date: Tue, 30 Apr 2019 16:03:10 +0000
Message-ID: <60345.c488012051@nixpkgs.nixlore.dev>
In-Reply-To: <60345@nixpkgs.nixlore.dev>
References: <60345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60345#issuecomment-488012051
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to have a function with inputs a list of human-friendly platforms, which would be used to list the "non-encompassing" platforms only?

e.g.

```
repl> plats = ["all" "unix" "x86_64-linux" "i686-linux" "aarch64-linux" "x86_64-darwin"]
repl> humanisePlatforms plats platforms.unix
["unix"]
repl> humanisePlatforms plats platforms.all
["all"]
repl> humanisePlatforms plats platforms.linux
["x86_64-linux" "i686-linux" "aarch64-linux"]
repl> humanisePlatforms plats [ "x86_64-linux" "x86_64-darwin" ]
["x86_64-linux" "x86_64-darwin"]
```

The first parameter is the desired filtered list, the second parameter is whatever a `meta.platforms` can be.

The main idea being that if it is one of those "big" platforms which brings in all, only list the bigger one. Not sure if the demo entirely makes sense, and how much of this is possible or not.

Such a function would be used to directly map into the user-friendly list for the website.

Additionally, it would be nice to have a `mechanisedPlatforms` with the same inputs, but returning *all* matching platforms, not only the minimum set to represent them. This could be used in a next iteration of the package search to filter e.g. by `x86_64-darwin` and show only the packages matching it, without the website having to know about how platforms map.
