From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-desktopitem: make genericName optional
Date: Fri, 24 Aug 2018 01:20:58 +0000
Message-ID: <26416.c415621653@nixpkgs.nixlore.dev>
In-Reply-To: <26416@nixpkgs.nixlore.dev>
References: <26416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26416#issuecomment-415621653
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My preference: merge this PR and then make a new branch off master to make the `${out}/share/applications` -> `${out}` change.

I tend to agree with this; the changes are orthogonal and can live fine independently from each-other. (Abstracting away the wish to not incurr two rebuilds)

Additionally, some `makeDesktopItem` calls could drop their (redundant) genericName in the future (e.g. zsnes).

* * *

I have verified a couple of the affected derivations (some I expected a short build time for), and all work as-is. Tried removing a `genericName` and it built as expected.
