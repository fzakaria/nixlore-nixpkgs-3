From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] konsole: fix arrow keys
Date: Tue, 04 Dec 2018 18:46:14 +0000
Message-ID: <51412.c444212016@nixpkgs.nixlore.dev>
In-Reply-To: <51412@nixpkgs.nixlore.dev>
References: <51412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51412#issuecomment-444212016
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will work for this issue, but e.g. if you add other programs that provide data files that konsole uses then it won't pick them up.

The usual mechanism for this is `XDG_DATA_DIRS`. You're adding the konsole `/share` output, which will make it pick up the stuff packaged with konsole, but other stuff needs to go in the system `XDG_DATA_DIRS` for konsole to find it. But if we had that working then we wouldn't need this at all, since the konsole `/share` files would be picked up in exactly the same way.

So why don't we pick them up? The answer is because we don't (usually) merge in all the subdirectories of `/share`. So we just ignore the ones that konsole needs. Normally you can only change that with a nixos module. The Plasma module, for example, does so.

Previously I've thought that was good, but increasingly I wonder if we should just link the whole of `/share` by default. (see https://github.com/NixOS/nixpkgs/issues/47173)

So I guess this is an okay solution, but we should be aware that konsole may still not work "properly" when you're not running Plasma.
