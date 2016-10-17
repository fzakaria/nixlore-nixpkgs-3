From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bring Darwin frameworks and libs into scope in all packages by default
Date: Mon, 17 Oct 2016 20:21:50 +0000
Message-ID: <10653.c254322083@nixpkgs.nixlore.dev>
In-Reply-To: <10653@nixpkgs.nixlore.dev>
References: <10653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10653#issuecomment-254322083
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To ground things like name collision concerns a bit, here is [the list of identifiers](https://gist.github.com/acowley/d774720db685d003bb50daae240a022b) that would be brought into scope.

I would like to see some simplification to the mechanism by which darwin-specific dependencies are pulled in:
- the current need to `inherit` from multiple places is a nuisance
- frameworks are quite highly coupled, resulting in there being several ways to write a list of dependencies such that everything needed is included (e.g. you can just depend on `Cocoa` to pull in everything it depends on)

I think I'd be more inclined to have a simple (maybe default scope) way of bringing in a large subset of the system frameworks, `libobjc`, and `xpc` rather than everything included in the above-linked list. Would that kind of approach appeal to anyone else? It might not be possible to agree on a list of essential frameworks (straw man: `Cocoa`, `AVFoundation`, `AGL` and their transitive dependencies), but I'd be up for trying to do so.
