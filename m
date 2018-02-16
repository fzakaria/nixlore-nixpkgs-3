From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: no pulseaudio by default
Date: Fri, 16 Feb 2018 16:15:17 +0000
Message-ID: <35041.c366281047@nixpkgs.nixlore.dev>
In-Reply-To: <35041@nixpkgs.nixlore.dev>
References: <35041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35041#issuecomment-366281047
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Well, maybe not in NixOS, but in SLNOS there is a big change, because pulseaudio libs require systemd, dbus and deps.

Then I wholeheartedly encourage you to apply this change to SLNOS.

Note that this PR in its current form will not remove libpulseaudio from that many closures (so not so much a "big change"), as it only covers a small portion of the uses of libpulseaudio. If you're intent on getting rid of it properly, you'll want to either remove it completely or find all other uses and make those conditional on the config too.

>It is true that if you want to have pulseaudio you will have to rebuild some of packages yourself after this PR. I think this is a good thing, as it makes it harder to shoot yourself in the foot.

NixOS is not such an opinionated distro IME.
