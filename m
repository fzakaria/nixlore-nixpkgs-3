From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Sat, 07 Aug 2021 20:26:49 +0000
Message-ID: <66415.c894703448@nixpkgs.nixlore.dev>
In-Reply-To: <66415@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#issuecomment-894703448
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All review comments addressed; a few weren't applied, or were applied only with modifications:
- `fetchsvn` cannot take a `meta` attribute
- `"${foo}"` is not equivalent to `"${toString foo}"` when foo is an integer
- `blitz`'s usage of `optional`/`optionals` is necessary

And a few other problems were found and addressed:
- `<` and `>` need to be escaped in option documentation or `docbook` falls over
- `deliantra-arch` and `deliantra-maps` are (unlike the `crossfire` versions, which can be used as is) fairly slow to build, so I removed `hydraPlatforms = []` from them
