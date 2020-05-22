From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow mpv to use youtube-dl provided at runtime
Date: Fri, 22 May 2020 14:16:11 +0000
Message-ID: <88136.c632715865@nixpkgs.nixlore.dev>
In-Reply-To: <88136@nixpkgs.nixlore.dev>
References: <88136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88136#issuecomment-632715865
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar 

> if a program does nothing more then use a certain executable from $PATH and that executable is not needed for the most basic functionality of the program, then it's easier for most people if it'll use the $PATH of the calling environment as expected by most people and as it is in every other "normal" distro.

Well, I think NixOS is not a "normal distro". Please, don't take it harshly (I am a bit bad conveying the right emotions in my mother tongue, how much more a foreign one!).

As the guys above said, specially @jtojnar, NixOS is _deterministic_ - or, in other more nuanced words, you have a very huge burden of proof if you want to implement something that goes against determinism.

If some thing changes the behavior of another thing, then the relationship between these two things is to be made explicit, let it be by us Nixpgs maintainers or by the user (via configuration files, command-line options, even environment variables or whatever).

> The idea is that I think most users expect their installations to have an effect on the usage of an executable by another program. 

I very don't like an elitistic way to think about "user's necessities" here. But I don't think the users really know what they want.

A thing that makes me choose NixOS as my main (and only) distribution is the fact I know that a single configuration file specifies all my system and I don't need to worry about unexpected behaviors like "installing a kernel patch will break video driver". Thinking in terms of "structured programming", NixOS doesn't hide states in global variables.

And your solution makes `youtube-dl`a "global variable" to an otherwise working `mpv`.

> Not to mention recompilation.

Seriously, I would prefer recompilation if the other option is state leaking. MPV is not a huge software like, say, Libreoffice or X11, and it doesn't have huge dependencies as a full Rust environment that isn't always pre-installed.

Nonetheless, I recognize the value of your consideration. It isn't elegant to recompile mpv just because we change youtube-dl, because youtube-dl is not a build-time dependency of mpv, but just a runtime one (or at least it is what I conclude by looking at it). In a certain sense, it points a "flaw" in the way we are packaging mpv. 

Fortunately, you have pointed out a better solution: an external wrapper. I am all in your idea now I am reading it!

> Hence I'd vote for even removing any $PATH modifications in the wrapper, but as this will be incompatible with what some users' usage of this derivation

As I have said, I will take the side of us Nixpkgs. Removing $PATH modifications in the wrapper looks way better.
