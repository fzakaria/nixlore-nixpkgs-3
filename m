From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OracleJDK: use fetchurl instead of requireFile
Date: Wed, 25 Feb 2015 13:08:17 +0000
Message-ID: <6557.c75956509@nixpkgs.nixlore.dev>
In-Reply-To: <6557@nixpkgs.nixlore.dev>
References: <6557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6557#issuecomment-75956509
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, thanks for the hint on curlOpts, I'll change that.

But before I go ahead and make the changes, I would like to have a decision on the licensing issue and on whether to download OracleJDK automatically, or not.

Of course I would be strongly in favor of it!

In my opinion NixOS would only distribute a build tool, and I don't see a problem in that. At the moment one has to set "allowUnfree=true;", so that the user has to take a conscious decision on whether to use software that requires an EULA.
It might be worth thinking about a general framework where the user can accept individual licenses, like suggested by @nbp on the mailing list.
But for now, I would just want to replace "requireFile" with "fetchurl".
