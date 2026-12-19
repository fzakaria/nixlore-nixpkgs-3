From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Discord's move from Electron to Rust (Discord Phoenix)
Date: Sat, 19 Dec 2026 23:46:13 +0000
Message-ID: <583381.c7876908517@nixpkgs.nixlore.dev>
In-Reply-To: <583381@nixpkgs.nixlore.dev>
References: <583381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583381#issuecomment-7876908517
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Once Phoenix is the default, whether to move it to pkgs/by-name/di/discord (and alias discord-phoenix to it) or keep discord-phoenix and alias pkgs.discord to it
> 
> I don't see much sense in having two attributes that point to the same thing

It allows people to specify what they want. Nixpkgs' handling of Python is a good example: `python3` currently points to the same package as `python314`. If you just want the latest generally supported version of Python, you specify `python3` in your dependencies / environment list / whatever. If you specifically need Python v3.14, you specify `python314` and you can be confident it won't bump to v3.15.

I think it's sensible to have `discord`, `discord-electron` and `discord-phoenix` as separate packages. For now, `discord` and `discord-electron` are identical, and once upstream makes Phoenix their default, we change `discord` to be `discord-phoenix`. That way, anyone downstream who specifically wants the Electron or Phoenix versions can use those specific package attributes, and anyone who just wants the default Discord experience can use the unqualified `discord` attribute.
