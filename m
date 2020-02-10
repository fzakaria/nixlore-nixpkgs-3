From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Mon, 10 Feb 2020 15:45:13 +0000
Message-ID: <78640.r355980260@nixpkgs.nixlore.dev>
In-Reply-To: <78640@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#pullrequestreview-355980260
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: for the idea, it's good that somebody is tackling this.

In terms of implementation, I think we can get away with much less machinery by introducing:
```
lib.secretPath = path: { type = "path to secret"; __toString = _: toString path; };
```
This is enough to encapsulate the original path so it doesn't get added to the store when interpolated in values no?

Then the module option would also wrap the value in a secretPath if it's not already a secretPath.

I might be missing a use-case. It would be interesting to lay the out with a few examples.
