From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: scdaemon built with gnupg21 crashes on startup
Date: Wed, 14 Dec 2016 23:00:45 +0000
Message-ID: <20484.c267184157@nixpkgs.nixlore.dev>
In-Reply-To: <20484@nixpkgs.nixlore.dev>
References: <20484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20484#issuecomment-267184157
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that we have two simultaneous versions of CoreFoundation.framework, one built purely, and the other one brought in transitively because we depend on an impure framework from the outside world (which in turn depends on the system CoreFoundation). I can't remember if that's an automatic recipe for failure (they do stuff at startup to global things, and might conflict there) or if things only go south if you pass a CF value allocated with one of the libraries to the other, but it generally gets unpleasant.

I _think_ the best solution we have for now is roughly as follows:

1. Fix `wrapProgram` to not screw things up if you apply more than one wrapper to the same program (see [here](https://github.com/NixOS/nixpkgs/issues/11586))
2. Write a hook for all our macOS SDK frameworks that automatically adds a "fixup" step to anyone depending on them, where the step basically calls `wrapProgram` on everything in `bin` to pass in `DYLD_FRAMEWORK_PATH` as we did above
3. Allow people to disable #2 if it's annoying or to invoke it by hand if there are programs outside of `bin`
