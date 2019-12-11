From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Wed, 11 Dec 2019 02:48:55 +0000
Message-ID: <53843.c564355513@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-564355513
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`defaultSession` means which session to select if none has.
It doesn't persist after subsequent selections. This had me confused at first because it looks like it's used for other things. We should adjust the option description.

##### About GDM
What we're doing in GDM is interesting, we set the session for every user unconditionally.
So using `defaultSession` for that actually makes an unexpected behavior.
@jtojnar Should we keep this feature in gdm, but rescope it under a `session` option under `gdm`?
If we're interested in baking in a default-session feature, I could write it into a sub-command in `set-session.py`.

##### About SDDM
It actually [doesn't support AccountsService](https://github.com/sddm/sddm/issues/346) or a setting like [`DefaultSession`](https://github.com/sddm/sddm/issues/326).
The heuristic it has for choosing the "default session" is just whatever session comes first in alphabetical order. So using `defaultSession` here makes no sense because it's not supported.

I'll also quote
> Currently, such a setting exists only for auto-login, but what session we default to for manual login also matters to users.

because this option is implemented just in the autologin configuration
* https://github.com/sddm/sddm/blob/fa5d8436d03c90403ed0a3a397039f88b249d764/data/man/sddm.conf.rst.in#L220

I believe the assert **should** be here, but it should be an option `autoLogin.session`.

It appears opensuse has implemented setting a default session with their alternates mechanism
* https://github.com/sddm/sddm/issues/326#issuecomment-536512758

##### About LightDM
The `user-session` configuration option is scoped per seat, and it's documented as a default.
It actually uses AccountsService so it's already more feature-full.
I believe an assert here **doesn't** make sense.

##### Out of scope thoughts:
Let's make `auto` a module only available for nixos tests.
This module allows root autoLogin, so we would break that for users, but they shouldn't be using it anyways. This gives the impression like `auto` is some special display manager, when it's just lightdm's interface and special pam rules to allow root autoLogin. Its only been useful for NixOS's testing, so I believe this is where it belongs.
