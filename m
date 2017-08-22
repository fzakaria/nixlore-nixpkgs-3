From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mailpile now available as 1.0rc1
Date: Tue, 22 Aug 2017 17:13:21 +0000
Message-ID: <28111.c324092463@nixpkgs.nixlore.dev>
In-Reply-To: <28111@nixpkgs.nixlore.dev>
References: <28111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28111#issuecomment-324092463
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nearly all of the packaging work is having a nix file for it, preferably in nixpkgs. Build-bots are optional, since nix can compile from source. Having a binary package is nice but unnecessary (especially since this is a python package), so most of what your build-bot would do is verify that it builds (which is likely, since it's a python package without any tests).

I guess you could provide a channel, but it will lag behind and be a pain for everyone to install and use.

You should probably just [accept](https://aur.archlinux.org/packages/mailpile/) [downstreams](https://gpo.zugaina.org/mail-client/Mailpile) [exist](https://pypi.python.org/pypi/mailpile/) and people want to use your software, and not stop them from doing that. You could add a version check that yells at them, if you have to. Or even take down old releases so people can't install them (which I hate). You are also welcome to pull-request version bumps yourself, they usually end up in the hands of the people within a few days after getting into the repo. We have some security people ( @grahamc) as well, for anything time-sensitive.
