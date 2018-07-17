From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: (re)add forceSystem
Date: Tue, 17 Jul 2018 22:09:17 +0000
Message-ID: <43669.c405744624@nixpkgs.nixlore.dev>
In-Reply-To: <43669@nixpkgs.nixlore.dev>
References: <43669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43669#issuecomment-405744624
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops - yeah the recurseIntoAttrs was meant for a different branch.

I think x86_64-linux is the only instance where we do support building on another system (i686-linux). Otherwise for forceSystem to work you would need remote builders setup or to luck out and get if from the cache. So we definitely don't want Nixpkgs users to have to rely on that. That creates too much of a situation where it works for one person at one time but breaks for everyone else at other times.

I don't have any problem with people using something like this in their own configs but it's hard to separate the two out. I have opened #43692 that will make it a little easier to enforce this kind of thing. This would make it so that you can use the alias locally but on Hydra & OfBorg there will be an evaluation error.

/cc @ericson2314
