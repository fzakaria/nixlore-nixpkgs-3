From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Tue, 07 Apr 2020 04:47:18 +0000
Message-ID: <61923.c610170909@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-610170909
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Thanks for writing a summary, this will probably help someone to understand the situation.

Of course, an assertion is better than silently producing a broken configuration (or, even worse, a configuration that is not broken immediately, but will fail on a fresh instance).

> We should indeed have added a release note to 19.09, and could still backport it.
> What do you think of the following release note entry?
>
> 17e780d

Instead of this, I would rather see the commit reverted altogether, so that the functionality I'm using was restored, instead of being properly documented as removed.

Or, perhaps even better, the `createDatabase` option could be split into options `createDatabasePeerAccess` and `createDatabasePasswordAccess`, whereas `createDatabase` could declared as a deprecated alias of `createDatabasePasswordAccess`.
