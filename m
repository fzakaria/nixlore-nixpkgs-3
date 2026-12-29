From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iterm2: 3.7.4 -> 3.7.11
Date: Tue, 29 Dec 2026 14:27:56 +0000
Message-ID: <606218.r6546306767@nixpkgs.nixlore.dev>
In-Reply-To: <606218@nixpkgs.nixlore.dev>
References: <606218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606218#pullrequestreview-6546306767
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229142756.SlK_eLLf5S06FdDnWtW5o5foVEj9V3jK_9sh3mCsUHU@z>

Approved.

I built on `aarch64-darwin`. The package opens correctly.
nit: the PR title still says 3.7.4 -> 3.7.10 even though the force-pushed commit is 3.7.11.

```
$ nix run nixpkgs#nixpkgs-review -- pr 606218 -p iterm2
1 package built:
iterm2

$ APP=./results/iterm2-aarch64-darwin/Applications/iTerm2.app
$ defaults read "$PWD/$APP/Contents/Info.plist" CFBundleShortVersionString
3.7.11

$ codesign --verify --deep --strict --verbose=2 "$APP"
iTerm2.app: valid on disk
iTerm2.app: satisfies its Designated Requirement

$ spctl -a -vv "$APP"
iTerm2.app: accepted
source=Notarized Developer ID
```

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
