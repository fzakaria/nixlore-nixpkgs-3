From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/munin: New options (and some bugfixes) for service configuration
Date: Wed, 30 Jan 2019 23:27:47 +0000
Message-ID: <51980.c459152294@nixpkgs.nixlore.dev>
In-Reply-To: <51980@nixpkgs.nixlore.dev>
References: <51980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51980#issuecomment-459152294
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using those options, yes, and I found that to be sufficient. I have a checkout of munin-contrib that I point `extraAutoPlugins` at, and while hardcoded `/bin/` and `/sbin/` paths aren't really used in the mainline munin plugins, they are extremely common in munin-contrib (either directly, or by manually setting `PATH=/bin/:/usr/bin/:/sbin/:/usr/sbin/` at the start of the file or similar).

This quick and dirty patch probably doesn't catch _everything_, but it's sufficient to get the plugins I wanted working and it doesn't seem to break anything that wasn't already not working.

That said, I think the _right_ approach here is to have a separate munin-contrib Nix package and apply these fixes as part of the build process, and/or try to get patches upstreamed to remove hardcoded executable paths from contrib. This was just much faster to do, since I was already working in this file.

I don't feel particularly strongly about `internAndFixPlugins`; if you think it's too gross and/or dangerous to be part of the options, I can apply it to my checkout of munin-contrib in place and remove the autopatching behaviour from `extraPlugins` and `extraAutoPlugins`.
