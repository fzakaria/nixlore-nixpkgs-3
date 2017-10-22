From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Libabc: add new libabc package
Date: Sun, 22 Oct 2017 00:12:32 +0000
Message-ID: <30566.c338441326@nixpkgs.nixlore.dev>
In-Reply-To: <30566@nixpkgs.nixlore.dev>
References: <30566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30566#issuecomment-338441326
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kquick,

I apologize for getting back to you late. I had way too many Nixpkgs notifications, so I ignored them for a time. Thank you for the manual ping, I'm back in action now!

I agree with @Mic92 actually that having them both in the same place would be ideal, using the new shared output functionality. The main reason is: it's simply a lot easier to maintain for everyone when I won't have to go through and maintain multiple copies. (The `yosys` package actually uses its own variant of `abc`, but this is luckily less annoying since it abstracts away the details...)

However, `abc` has a very weird build system (I was actually fighting it on Windows recently); for example, I don't think the static Makefile variant actually builds shared objects, but we tend to like those for our `-dev` packages, but the CMake build was less reliable for me. It's all a bit odd...

In any case, if you have something that works for you now, I might be able to test @Mic92's changes and write up a  patch and have you test it, if that's OK.

Also: The reason I named the `abc` package `abc-verifier` is because there was already some bizarre `abc` package (some kind of weird "Aspect Oriented" thing, IIRC?) that was effectively unmaintained, but I was hesitant about just blindly renaming it. However, I removed that quite a while ago, I think, meaning that anyone who encountered it would have already hit that issue at least. `abc-verifier` isn't an especially good name, either, IMO, though... But I'm not entirely sure how many users there *really* are, so I'm sort of ambivalent on changing it, honestly. Most people probably use the expr name rather than the `.name` attribute to resolve their packages...
