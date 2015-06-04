From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make polkit optional for a minimal gui system
Date: Thu, 04 Jun 2015 08:19:55 +0000
Message-ID: <8147.c108780502@nixpkgs.nixlore.dev>
In-Reply-To: <8147@nixpkgs.nixlore.dev>
References: <8147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8147#issuecomment-108780502
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fread2281 turns out that gnome-shell uses javascript. So you didn't save any disk space at all.

About large security surface, polkit itself probably doesn't have a vulnerability since 1 year, I haven't heard anybody complaining about security issues with polkit until now.

Anyway, apart the missing rationale, I will review this. I'm not opposed to adding optional stuff if people is willing to use it, it's written nowhere everything should be tested by everyone. Hence it's easy, "I'm not going to maintain this gnome stuff without polkit", problem solved.
- [ ] In your PR polkit is disabled by default. Please enable it by default by replacing all the `or false` with `or true`.
- [ ] The NM plugins should be aware of the fact that NM has been compiled with polkit support, without telling that explicitly everytime which is very error prone. Please add `passthru.polkitSupport = true;` to networkmanager and use that in the plugins.
