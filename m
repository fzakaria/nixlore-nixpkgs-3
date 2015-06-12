From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Fri, 12 Jun 2015 11:50:19 +0000
Message-ID: <8299.c111466901@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-111466901
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Opt-in is when a feature is disabled by default, and enabled by request from user (`.override { disableRuntime = true; }` in our case), and opt-out is the opposite.
2. Well, we can try the latter and mark untested libraries with a comment; when a problem arises (and if there wouldn't be enough info in logs to determine the source), we'd ask the reporter to comment out all the "untested" libraries, add them one-by-one and tell us which are needed to ease looking for the broken one. Even "tested" ones might have some obscure API corner cases which have changed over time if its authors were slack with soversion, and which would be exposed in some rare game.
