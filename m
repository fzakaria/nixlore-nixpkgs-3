From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperspace: init at 1.1.4
Date: Thu, 18 Nov 2021 23:25:35 +0000
Message-ID: <73564.c973418645@nixpkgs.nixlore.dev>
In-Reply-To: <73564@nixpkgs.nixlore.dev>
References: <73564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73564#issuecomment-973418645
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates/notes for anyone reading this in the future:

* NPL is a bit of a mess, it seems? Not free (I think we discussed this somewhere previously too), according to hyperspace discussion on changing its license (not linking to avoiding bombing them with mention, LMK if curious/can't find), bumped to v4 from the v1 included with this PR originally.  Authoritative URL for this version is tricky, it seems NPL author wants folks using v7+ and deprecated the v4 repository ... anyway this seems correct for hyperspace, which explicitly uses "NPLv4".
* As I recall, the runtime deps are needed because they're looked for but not linked against explicitly, now that we have to pull in mesa for libgbm I'm unsure if that makes sense re:libGL.  Leaving as I think libGL is preferred unless mesa itself is explicitly needed.
* There's an appimage alternative they provide which might be preferred (if simpler to package), I don't know if there's a reason I went for the .deb.  Seems less opaque :).  In theory we could maybe bundle this ourselves but I haven't explored this, as the tooling isn't very Nix-compat (node).  Staying the course for now.

---

Addressed review feedback, thank you! Sorry for delay! :)

----

Tested the result and seems to work as expected so far.

The icon is... X11 logo? Which suggests something strange happening but I don't think is critical.

--

Well anyway, here's the latest hyperspace :).
