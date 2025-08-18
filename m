From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Mon, 18 Aug 2025 17:59:52 +0000
Message-ID: <61575.c3197896287@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-3197896287
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Middler‐ground proposal: just add these outputs or `withStatic` flags manually, like we already have throughout the tree, for the libraries that motivate use of `pkgsStatic` within Nixpkgs? Then ban `pkgsStatic` inside Nixpkgs and leave it for end users only.

I'm not so much concerned about removing `pkgsStatic` *from within Nixpkgs*, but about replacing it entirely. I *am* one of these end users, and the way it currently works.. is just not enough. For all the reasons already given.

I'm currently still trying to figure out whether putting the static libs into the dev output would work - or whether we'd need an entirely different output, which is only made available when actually linking statically to not confuse the build systems with presence of both static and shared libs. I think this was the primary motivation of introducing the current `pkgsStatic`.

> Also, I think we would still want a way to adjust the default for linking executables for end users, so that you can build entire static systems.

While I agree, it would be great if we could find a way to do this in a way that still re-uses all the already-built and cached derivations (those with both static and shared libs). This would make building such a system so much easier to do.
