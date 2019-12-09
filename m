From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/slim: remove
Date: Mon, 09 Dec 2019 05:44:38 +0000
Message-ID: <73251.c563073432@nixpkgs.nixlore.dev>
In-Reply-To: <73251@nixpkgs.nixlore.dev>
References: <73251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73251#issuecomment-563073432
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> that it is not actually unmaintaned since Gentoo guys maintain it in https://gitweb.gentoo.org/repo/gentoo.git/tree/x11-misc/slim/files.
>
> I mentioned that Gentoo had patches from certain places, we haven't identify their sources or authorship.
> My initial assumption is that they're patches left behind from various efforts to fix certain things about slim. A distro carrying patches doesn't connotate the intrinsically different type of maintenance slim needs, a developer and proper systemd support.

I looked over them, and all of those patches seem very sane, most are trivial.

Of those patches https://gitweb.gentoo.org/repo/gentoo.git/plain/x11-misc/slim/files/slim-1.3.5-arm.patch and https://gitweb.gentoo.org/repo/gentoo.git/plain/x11-misc/slim/files/slim-1.3.6-envcpy-bad-pointer-arithmetic.patch fix actual bugs.

Systemd support is implemented with two patches https://gitweb.gentoo.org/repo/gentoo.git/plain/x11-misc/slim/files/slim-1.3.6-systemd-session.patch and https://gitweb.gentoo.org/repo/gentoo.git/plain/x11-misc/slim/files/slim-1.3.5-disable-ck-for-systemd.patch both of which told me more about systemd than about slim, as I expected.

The rest are changes to the build scripts and Gentoo-specific things.

I'd say that's pretty high quality software, considering the date of the last release.

> I would mention that it's more reasonable to remove something when alternatives exist, but it stands you weren't pleased with that reasoning https://github.com/NixOS/nixpkgs/pull/30890.

Yes, I don't consider lightdm to be an alternative to slim. It is 6 (!) times larger. It also pretty much broken for automatic logins.

> Also, a display-manager is a much different kind of software than the examples you've mentioned.
> You can say certain software requires different types of effort in upkeep. I'm easily convinced it's much more difficult than an emacs mirror mode or a Firefox plugin.

Why? X11 authorization and session infra is set in stone, more or less. AFAICS, the only source of breakage there is systemd.

> I'm thinking of security too.

1) It's not a default.

2) It requires keyboard input. Which, pretty much, means physical access to the machine. Which makes all the usual security arguments moot.

3) Even then, I would argue that slim is _more_ secure than lightdm by any reasonable metric. It requires less libraries, thus less code, less bugs. It's login and lock screen theming mechanisms are much simpler, don't allow any scripting.

I reverted this locally, added Gentoo patches on top. Building a NixOS VM now. Will test and then PR the result later.
