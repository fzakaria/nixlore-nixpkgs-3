From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename StartLimitInterval to StartLimitIntervalSec for all systemd services
Date: Thu, 30 Aug 2018 15:02:34 +0000
Message-ID: <45785.c417352013@nixpkgs.nixlore.dev>
In-Reply-To: <45785@nixpkgs.nixlore.dev>
References: <45785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45785#issuecomment-417352013
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat `StartLimitInterval` doens't get ignored, it has a backwards-compatible `/* obsolete alias */` in the code:

https://github.com/systemd/systemd/blob/2af83a2e41e0eaf6bf434b2afb652006833879d5/src/core/main.c#L673

But the stuff in #45786 is ignoring unknown options.
