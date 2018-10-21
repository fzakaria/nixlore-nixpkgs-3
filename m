From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Sun, 21 Oct 2018 22:03:11 +0000
Message-ID: <40706.c431708173@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-431708173
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure the macro is supposed to be internal to Qt5Gui?

Uh, well, yes and no. :grinning: CMake has a single global namespace so nothing is ever "private" except by convention. I think it is usually the case that macros intended for internal use begin with `_`, as this troublesome one does. I have observed that KDE packages, for example, refrain from calling these macros and generate their own instead. If this macro is supposed to be public, I don't see how we could support that in Nixpkgs; at minimum, we would have to return to providing only a monolithic Qt build.

> The schema seems to show the opposite.

I'm not sure what you mean. What schema are you referring to?
