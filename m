From: "dejanr" <dejanr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: npm link fails due to read-only fs
Date: Thu, 18 Aug 2016 08:22:22 +0000
Message-ID: <16441.c240656116@nixpkgs.nixlore.dev>
In-Reply-To: <16441@nixpkgs.nixlore.dev>
References: <16441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16441#issuecomment-240656116
X-GitHub-Login: dejanr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible to make a workaround for this by having a custom prefix inside ~/.npmrc. So if you create ~/.npmrc with content:

```
  prefix=~/.npm
```

Next time your run npm link or npm install -g, it would use ~/.npm as root folder.

It would be nice to incorporate this inside nodejs nix expression so it could use some global writable folder by default. I would take a closer look if we could have this in nodejs expression.
