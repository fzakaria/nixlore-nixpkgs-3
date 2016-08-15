From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building util-linux-2.28 on a grsecurity kernel fails at chmod
Date: Mon, 15 Aug 2016 02:21:26 +0000
Message-ID: <17501.c239716682@nixpkgs.nixlore.dev>
In-Reply-To: <17501@nixpkgs.nixlore.dev>
References: <17501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17501#issuecomment-239716682
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @joachifm,
Yep, I did try and it works perfectly. Sorry for not getting back to you.

If you'd prefer not to patch the build itself, would fixing this involve a change to the package's expression which adds the sysctl automatically?

On the other hand, does requiring this setting weaken chroot protections system-wide? I am assuming that, in a world where ideally everyone would use some subset of grsecurity (for what reasons would somebody _not_ want to use it? Performance?), we would want to support grsecurity as smoothly as possible. I guess, if the chmod protection specifically isn't very important either way, then just disabling it for everyone should be fine...?
