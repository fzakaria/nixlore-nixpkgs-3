From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: 0.11.1 -> 0.13
Date: Thu, 09 Aug 2018 12:08:02 +0000
Message-ID: <44226.c411735078@nixpkgs.nixlore.dev>
In-Reply-To: <44226@nixpkgs.nixlore.dev>
References: <44226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44226#issuecomment-411735078
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am no nixpkgs maintainer so feel free to ignore my comments :) My
experience with nixpkgs is that maintainers do pay attention to closure
size and while vim isn't huge it's not light either (also depends which
one, if you pull gvim then ouch)

I don't use vim but changing the astroid package would imply recompiling
astroid (which I would rather avoid for this kind of medium-sized
application).

For people using vim, vim would be in PATH most likely so it should work
out of the box, for the others they would change the setting anyway.
Astroid needs a fair bit of configuration anyway (notmuch, poll mechanisms
etc) so I am not too concerned about the out of the box experience. It
would be realy improved with home-manager integration.

I've said too much, let's hope a nixos member chimes in.

2018-08-09 19:52 GMT+09:00 Thomas Kerber <notifications@github.com>:

> I don't see that much of an issue with vim being a default dependency, and
> I do think there is value in having functional default behaviour. One thing
> I'm not sure about is the specific version of vim? I'd also note that
> EDITOR is often set to a terminal-only editor, in which case it's
> non-trivial to have sensible behaviour, as it would have to a) decide if
> EDITOR is graphical or not, and b) if not, decide which terminal emulator
> to launch it in.
>
> If this continues to be a concern, then maybe split the PR into a version
> update and adding vim as a dependency, so that at least the
> security-critical update can be used?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/44226#issuecomment-411718240>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AA2FOqRV0IwEkxJguJXMC7ifnJeVqylQks5uPBSAgaJpZM4VmMOM>
> .
>
