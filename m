From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Fri, 12 Jun 2015 11:24:18 +0000
Message-ID: <8299.c111457667@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-111457667
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam runtime is their collection of libraries which are known to game vendors along with their versions, so they can link to them and test against them. There are both good and bad sides in using it:

1) If library is self-contained (doesn't interact with other things in the system), it can be more smooth experience -- you have it already tested against the game (good example would be something like libjpeg).
2) OTOH if it's not (see our PulseAudio problem), you have to resort to LD_PRELOAD or something yet more awful and hope it works. (disclosure: I've done this PR because EU4 the game broke w.r.t. audio after update, again).
3) System libraries can include more features and fixes than bundled ones. One example I've heard of is surround sound in OpenAL.
4) OTOH, if system library has a big new update that breaks a game, you'll need to add another old version of it to `nixpkgs`, and that's only after you have detected the problem in the first place. GLEW would have been an an example of this if we did this earlier.
5) One can also argue that using system native libraries instead of bundled ones is more "aesthetically pleasing", "cleaner" and such ^_^

As far as I know, their runtime is based on Ubuntu 12.04 LTS -- and in three years, only NetworkManager, GLEW (I suspect because of tighter than needed soversions) and udev have updated enough to need an old version, so maybe the last point isn't so problematic.

Adding libraries to this list would indeed be needed when you find a game that needs some library -- but steam-runtime is of finite size, so if we would do this for some time, we would have a full Runtime eventually. We can also try to just add every package in Runtime to this list, but I haven't done this because even if I get soversions right, there is no guarantee a new version of something haven't changed API without changing soversion (I'm looking at you, NetworkManager) -- so I thought that adding them one-by-one for new games with proper testing from people who own them would be better. After some thought now though this would be a bad user experience, so maybe we'll be better adding everything that's in steam-runtime, checking only soversions -- after all, I don't have any statistics on libraries' authors breaking APIs of existing soversions.

Of course, that's only if we decide we want this after all ^_^. Maybe make this opt-in or -out?
