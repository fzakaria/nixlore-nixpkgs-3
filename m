From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hyperlinkSource = false` doesn't seem to be working
Date: Mon, 25 Jan 2016 03:15:19 +0000
Message-ID: <12567.c174383032@nixpkgs.nixlore.dev>
In-Reply-To: <12567@nixpkgs.nixlore.dev>
References: <12567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12567#issuecomment-174383032
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But if hscolour isn't run, shouldn't it not need to be built either?

Heh, silly me forgetting that even if `haskellPackages.hscolour` didn't colorize itself, we'd still need to disable coloring in all packages used to boot `haskellPackages`. How about instead always using the booting package set's hscolour? You may be interested in this https://github.com/Ericson2314/nixpkgs/commit/93986e6b2198071c414e6c311b6ae22ab2887219 as a foundation to to do so without overriding hscolour in the current package set (as is sometimes done today).
