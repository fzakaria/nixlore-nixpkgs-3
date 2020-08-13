From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Thu, 13 Aug 2020 05:39:35 +0000
Message-ID: <82743.r466293998@nixpkgs.nixlore.dev>
In-Reply-To: <82743@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#pullrequestreview-466293998
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this can and should be handled by the outer `mkOption`. I was focusing on the `submodule` invocation whereas the generated option line stems from the option that contains it.

Maybe I'm not the only one to make that mistake so I've put some suggestions to improve the docs to help module authors write docs.
I noticed that we'll have some repetition in the descriptions, so `formats` can be helpful by providing standard doc strings that can be interpolated into those.
It shouldn't be too much of a rabbithole to add that to `formats`, but it's also ok to just make the description in the example more complete.
