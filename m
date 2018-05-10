From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove lib.meta.enableIfAvailable
Date: Thu, 10 May 2018 16:24:48 +0000
Message-ID: <40255.c388106213@nixpkgs.nixlore.dev>
In-Reply-To: <40255@nixpkgs.nixlore.dev>
References: <40255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40255#issuecomment-388106213
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer the tl;dr as long as we keep on switching to `? meta.availible` and no null hacks, I'm good.

The idea behind `enableIfAvailable` is sort of "anonymous private use flags", indeed conflating things as you say. The crucial and *unwritten* invariant (that I just thought of :D) is the optional dep shouldn't affect the public interface, that way we know know other package need care. You can think of it as sort of the opposite end of the importance scale compared to your top-level use-flags idea.

But @dezgeg had some concerns that this was perhaps easy to abuse (say a supposed "optional" dep is actually "conditionally mandatory" on certain platforms, i.e. a sort dependent not independent), and now this would be the second time I'd be back-pedaling on where it should be used, so maybe its just better to push people towards things like `enableIfAvailable` to cut boilerplate.

Merge if you like :).
