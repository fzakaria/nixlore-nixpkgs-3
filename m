From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Merge pure-darwin stdenv
Date: Thu, 18 Jun 2015 17:04:22 +0000
Message-ID: <8363.c113222361@nixpkgs.nixlore.dev>
In-Reply-To: <8363@nixpkgs.nixlore.dev>
References: <8363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8363#issuecomment-113222361
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gridaphobe Good idea. The latest commit brings back the old stdenv and exposes the new one as `allStdenvs.stdenvDarwinPure`, so people who want to can use `replaceStdenv` to use the pure one if they want to build with the sandbox enabled.

We still do have `__impureHostDeps` on stdenv now, which does cause a mass rebuild.
