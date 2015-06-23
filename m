From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added popcorntime package
Date: Tue, 23 Jun 2015 07:38:54 +0000
Message-ID: <8423.c114393475@nixpkgs.nixlore.dev>
In-Reply-To: <8423@nixpkgs.nixlore.dev>
References: <8423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8423#issuecomment-114393475
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with npm and bower is that it can fetch sources from non
deterministic locations like latest git commit, and this is quite common.
While npm2nix handles this, what npm2nix does not handle are monthly
changes to npm and new(badly documented) supported formats of dependencies.
In such cases I would just like to have an option to disable this strict
nix determinism(and it's not nix problem, but s*itty package managers like
npm).

V pon., 22. jun. 2015 11:51 pop. je oseba Bjørn Forsman <
notifications@github.com> napisala:

> @offlinehacker https://github.com/offlinehacker: Same here. Or even
> broader, I sometimes question linux packaging ecosystem in general :-)
>
> @bobvanderlinden https://github.com/bobvanderlinden: Interesting. That
> sounds similar to what I did with a grails app at work. See
> fetchGrailsAppDeps in this example:
> https://gist.github.com/bjornfor/3f2fda1b1ce077225df5#file-grails-app-nix.
> Yeah, it doesn't re-use build dependencies (it downloads it for each app),
> but who cares. I will gladly let machines do more work if it means I can do
> less.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8423#issuecomment-114274795.
