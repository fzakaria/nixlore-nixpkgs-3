From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 29 Dec 2026 01:29:35 +0000
Message-ID: <531657.c8170490276@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#issuecomment-8170490276
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing I noticed is that we don't support fetching only the dependencies for a certain workspace. This is not a problem in most cases, but e.g. in `vscode-html-languageserver` we must now fetch the deps for the entire vscode repo instead of only a (small?) subset.

When I got the data for my previous comment I hadn't built these packages yet because their hash failed to update automatically, but now I did and it goes above 4GB too, which is _bad_:
```
diogotcorreia@build01 ~/nixpkgs (pnpm-fetch-cache-wip)> nix-store --query --size /nix/store/ba6m0qnywds5y21fqzkkrsh3br9x6lma-vscode-json-languageserver-pnpm-cache
4111759544
```

Not sure how to work around this :/
