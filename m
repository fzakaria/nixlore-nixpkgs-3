From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: Change mkAliasOptionModule to use the priority for the alias
Date: Sat, 23 Feb 2019 00:48:15 +0000
Message-ID: <54528.c466597021@nixpkgs.nixlore.dev>
In-Reply-To: <54528@nixpkgs.nixlore.dev>
References: <54528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54528#issuecomment-466597021
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just discovered this stuff in the lib, noticed it was introduced in #53397, but I don't understand the use case for `withPriority = false`.

Having read the aforementioned thread I still don't understand what is going on here, wasn't it just a bug that `mkAliasOptionModule` didn't copy the priority? Shouldn't `mkRenamed*` do the same too?

I.e. why that second function was introduced in the first place?

Shouldn't this PR just remove all `withPriority` stuff and always propagate the priority?
