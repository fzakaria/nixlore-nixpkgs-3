From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: use wrapQtAppsHook to fix execution
Date: Tue, 20 Aug 2019 14:31:22 +0000
Message-ID: <66796.c523042126@nixpkgs.nixlore.dev>
In-Reply-To: <66796@nixpkgs.nixlore.dev>
References: <66796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66796#issuecomment-523042126
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would rather not do that either until `anki` needs a lot, A LOT, of that `passthru` stuff.

I agree that the `passthru` attribute is probably the least-bad way to handle a one-off problem like this. My only reservation is that someone finds this example first and thinks it's the preferred solution, and then it proliferates. @oxij would you add a comment where the `passthru` is added that says something like, "this is a one-off solution for anki", so that it makes sense to someone looking at it out of context? Then I am happy to merge.
