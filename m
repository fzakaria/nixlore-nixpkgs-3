From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ice-bar: uncloseable update prompt at startup
Date: Mon, 21 Dec 2026 23:13:17 +0000
Message-ID: <516554.c7929892054@nixpkgs.nixlore.dev>
In-Reply-To: <516554@nixpkgs.nixlore.dev>
References: <516554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516554#issuecomment-7929892054
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently traveling, but from a quick glance, this looks like an upstream Ice issue, _possibly_ related to macOS Tahoe

We should probably disable automatic update checks in the nix package anyway

I'll get a fix in when I can. In the meantime, a quick workaround should be to quit Ice, run, and reopen it:

```sh
defaults write com.jordanbaird.Ice SUEnableAutomaticChecks -bool false
```

Some related upstream issues:
 https://github.com/jordanbaird/Ice/issues/681
 https://github.com/jordanbaird/Ice/issues/699
 https://github.com/jordanbaird/Ice/issues/837
