From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] monad-control: 0.3.3.0 -> 1.0.0.1 + reverse dependency upgrades
Date: Sun, 18 Jan 2015 12:09:07 +0000
Message-ID: <5790.c70405736@nixpkgs.nixlore.dev>
In-Reply-To: <5790@nixpkgs.nixlore.dev>
References: <5790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5790#issuecomment-70405736
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the changelog:

```
Switch the associated data types StT and StM to associated type synonyms.

This is an API breaking change. To fix your MonadTransControl or
MonadBaseControl instances simply remove the StT or StM constructors
and deconstructors for your monad transformers or monad.
```

I have included some impacted packages in this PR, but there may be others (among the [196](http://packdeps.haskellers.com/reverse/monad-control) reverse dependencies as of today), I've only checked those I use on a daily basis. Perhaps I should have used the staging branch ?
