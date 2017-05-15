From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dvorak keyboard layout disappeared from NixOS/Xorg
Date: Mon, 15 May 2017 12:58:52 +0000
Message-ID: <25526.c301467088@nixpkgs.nixlore.dev>
In-Reply-To: <25526@nixpkgs.nixlore.dev>
References: <25526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25526#issuecomment-301467088
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say we have to reopen #5638 if we do remove it completely. The reason that this was added in the first place is that the naming is a bit confusing for some countries — e.g. it being uk in one place and gb in another for the United Kingdom layout (and I always forget which one!). Not having a clear message as to why it fails is a pain.

I think parsing the rules files would be better, and I wanted to look into that but haven't got very far yet. Could it be as simple as `grep -E "$layout"'\s*=' ${cfg.xkbDir}/rules/evdev` in addition to checking the symbols directory?

https://www.x.org/docs/XKB/XKBlib.pdf may also be relevant
