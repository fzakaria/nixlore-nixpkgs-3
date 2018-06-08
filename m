From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Haproxy 1.8.9
Date: Fri, 08 Jun 2018 21:07:03 +0000
Message-ID: <41466.c395890497@nixpkgs.nixlore.dev>
In-Reply-To: <41466@nixpkgs.nixlore.dev>
References: <41466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41466#issuecomment-395890497
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer You had a strong opinion about breaking haproxy on darwin in #37998. Do you have any way to test a build on darwin? Ideally to provide a fix.

I've made several attempts at picking some of the upstream build fixes but they don't seem to fix (the complete) mess we get on darwin right now.

As I lack access to any kind of Mac system and start to question the benefit of spending a few more hours getting a hackintosh setup to debug this
I would propose to drop support for Darwin. At least until upstream addressed the issues or released a more stable version. To put it in perspective they are rewriting larger parts of the threading code on a minor/patch version...

cc the maintainers @garbas @fuzzy-id
