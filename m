From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 14:52:53 +0000
Message-ID: <36274.c371834510@nixpkgs.nixlore.dev>
In-Reply-To: <36274@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#issuecomment-371834510
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think these newlines confuse it, where without the newline it is clearly tied to the section.

Ok, fixed everywhere. It now groups things with an empty comment line.

> "To search packages"

Fixed.

> List of packages for the system profile, by attribute name.

Fixed.

> `-qaP '.*wget.*'`

Fixed everywhere.

> the NixOS channels

Fixed.

> Maybe add `See man configuration.nix.`

Done.

> Probably a bit much :)

It's not. See https://www.youtube.com/watch?v=yBA6u5IsXyc

> I think removing this section about mediakeys would make it easier to merge, since mediakeys being an option is a bit contentious.

IIRC the contention was "I run X11, my WM does this, I don't want this, please remove it". Since it's not enabled by default I don't think it's a valid argument.

Anyway, I moved that doc to the mediaKeys docstring and made into a tiny note. This way it should make the thing much less contentious, I hope. If you think it's still too much, I'm ok with removing it, but I think it's useful to keep it.

> Should probably drop this previous section, because the section about enabling sound explains it well enough I think.

I disagree, grepping the whole of nixpkgs for `apulse` gives no results that explain how and when to use it except this. Since Mozilla keeps pushing people to PA I think it's only fair to inform people that they can work around it with a single line of config.

Anyway, I rewrote that part to be shorter.

> I think all of the changes following here should probably be in the wiki instead.

I disagree.

I think the default `configuration.nix` should include everything you need to set to reboot into the new configuration and see properly working X11 desktop (including acceleration) with your favorite apps. So allowUnfree, GPU and desktop stuff is essential.

The network user account thing is more contentious, I agree. Note, however, that NixOS already does exactly this for system (as opposed to user) services (hence, another reason to distrust PA, just sayin') and that is not considered contentious for some reason (I suppose, because it requires zero configuration). However, I think it's essential to inform as many users as possible of the easiness of doing things this way. Many security-oriented sites recommend installing software that manages your keys/wallets onto your Android phone (seriously, Android phone!) instead of your desktop because Android does separate users for different apps by default. This makes me mad (because they recommend keeping secrets on a device that almost never updates it's kernel), twice so since they are essentially correct that it still gives more security than your average Linux install (because of the above), trice so since it's super easy to fix on OSes with declarative configs like NixOS. Which is why I wrote this part in the first place.

Anyway, I moved the `stateVersion` thing to the top, and added "you can ignore all of this" note before the thing to make it less contentious. I think it should stay. (Actually, I hope to eventually add notes on QubesOS-like setups there too, when NixOS accepts patches required to do that.)

Also, I think the wiki is either dead or should be dead and everything should be greppable directly in the repo. Also, related, I hate that most code in nixpkgs refers to manual pages via nixos.org URLs instead of just pointing to the text files in the repo itself. This is crazy, but it is understandable, because those files are in unreadable docbook format. The only thing that prevents "you only need to clone nixpkgs and you get everything" utopia is docbook. But that's outside of the scope of this PR.

Anyway, see the new patch. Will squash if all is ok.
