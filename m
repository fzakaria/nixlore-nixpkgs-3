From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.version: change from "pre-" to "post-"
Date: Fri, 12 Oct 2018 22:27:42 +0000
Message-ID: <48279.c429479777@nixpkgs.nixlore.dev>
In-Reply-To: <48279@nixpkgs.nixlore.dev>
References: <48279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48279#issuecomment-429479777
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji this PR targets `release-18.09`, so no, it wouldn't be 19.03pre-git (which it already is in master).

* * *

I'm not sure about this change, simply because this is something that wasn't done... ever? But not against the general idea!

When would the "18.09pre-git" (or "18.09post-git") be used? `nixos-rebuild` creates the relevant file when using a checkout for the system.

Assuming this change is wanted, I would prefer "18.09-git" instead of "post-git"; post-git seems weird to me.

Finally, maybe the solution isn't to add "pre-git" in versionSuffix, but to have "pre" be part of ".version" until it is released? What will break, if anything, if `.version` is `19.03pre` until the fork and release?
