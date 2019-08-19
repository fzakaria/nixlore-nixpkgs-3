From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.10.1 -> 0.12.0
Date: Mon, 19 Aug 2019 23:13:55 +0000
Message-ID: <66947.c522788923@nixpkgs.nixlore.dev>
In-Reply-To: <66947@nixpkgs.nixlore.dev>
References: <66947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66947#issuecomment-522788923
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the test failures boil down to `starship module directory --path=somethingThatDoesntExist` panicking. I'm surprised you were able to build it on NixOS since the check phase fails for me when `HOME=/homeless-shelter` or when building with sandboxing (due to `/etc` not being available).

This is being tracked in https://github.com/starship/starship/issues/199. In the meantime, we could just disable the check phase on the package.
